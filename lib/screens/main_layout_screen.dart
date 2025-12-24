import 'package:flutter/material.dart';
import '../models/user_progress.dart';
import '../models/quiz_topic.dart';
import '../models/achievement.dart';
import '../services/user_service.dart';
import '../services/auth_service.dart';
import '../services/friends_service.dart';
import '../services/chat_service.dart';
import '../services/achievements_service.dart';
import '../services/localization_service.dart';
import '../services/category_progress_service.dart';
import '../services/streak_service.dart';
import '../models/streak.dart';
import 'quiz_screen.dart';
import 'leaderboard_screen.dart';
import 'profile_screen.dart';
import 'friends_screen.dart';
import 'chat_screen.dart';
import 'settings_screen.dart';
import 'login_screen.dart';
import 'micro_challenges_screen.dart';
import 'simulation_lab_screen.dart';
import 'cyber_battle_screen.dart';
import 'cyber_rooms_screen.dart';
import 'cyber_cup_screen.dart';
import 'story_mode_screen.dart';
import 'learning_roadmap_screen.dart';
import '../widgets/achievement_notification.dart';

enum NavigationItem {
  categories,
  microChallenges,
  simulationLab,
  cyberBattle,
  cyberRooms,
  cyberCup,
  storyMode,
  learningRoadmap,
  profile,
  rankings,
  friends,
  settings,
}

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  final UserService _userService = UserService();
  final AuthService _authService = AuthService();
  final FriendsService _friendsService = FriendsService();
  final ChatService _chatService = ChatService();
  final AchievementsService _achievementsService = AchievementsService();
  final CategoryProgressService _categoryProgressService = CategoryProgressService();
  final StreakService _streakService = StreakService();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  
  UserProgress? _userProgress;
  NavigationItem _selectedNavItem = NavigationItem.categories;
  bool _isLoading = true;
  List<Achievement> _pendingAchievements = [];
  Streak? _userStreak;

  @override
  void initState() {
    super.initState();
    _loadUserProgress();
    _updateStreak();
  }

  Future<void> _updateStreak() async {
    await _streakService.updateStreak();
  }

  Future<void> _loadUserProgress() async {
    final progress = await _userService.getUserProgress();
    final streak = await _streakService.getStreak();
    setState(() {
      _userProgress = progress;
      _userStreak = streak;
      _isLoading = false;
    });
    
    // Check for new achievements
    if (progress != null) {
      final newAchievements = await _achievementsService.checkAchievements(progress);
      if (newAchievements.isNotEmpty) {
        setState(() {
          _pendingAchievements.addAll(newAchievements);
        });
      }
    }
  }

  void _removeAchievement(Achievement achievement) {
    setState(() {
      _pendingAchievements.remove(achievement);
    });
  }

  Future<void> _handleSignOut() async {
    final isTurkish = LocalizationService.currentLanguage == AppLanguage.turkish;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.black,
        title: Text(
          LocalizationService.get('sign_out') + '?',
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          isTurkish ? 'Çıkış yapmak istediğinize emin misiniz?' : 'Are you sure you want to sign out?',
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              LocalizationService.get('cancel'),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'SIGN OUT',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await _authService.signOut();
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    }
  }

  Widget _buildDrawer() {
    final isTurkish = LocalizationService.currentLanguage == AppLanguage.turkish;
    
    return Drawer(
      backgroundColor: Colors.black,
      child: Column(
        children: [
          // User info header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.white, width: 1),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _userProgress?.username.toUpperCase() ?? 'USER',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '${LocalizationService.get('level')} ${_userProgress?.level ?? 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                if (_userStreak != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text('🔥', style: TextStyle(fontSize: 14)),
                      const SizedBox(width: 4),
                      Text(
                        '${_userStreak!.currentStreak} day streak',
                        style: const TextStyle(
                          color: Colors.amber,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // Navigation items
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(
                  NavigationItem.categories,
                  Icons.category,
                  LocalizationService.get('categories'),
                ),
                _buildDrawerItem(
                  NavigationItem.microChallenges,
                  Icons.flash_on,
                  'Micro Challenges',
                ),
                _buildDrawerItem(
                  NavigationItem.simulationLab,
                  Icons.science,
                  'Simulation Lab',
                ),
                _buildDrawerItem(
                  NavigationItem.cyberBattle,
                  Icons.sports_esports,
                  '1v1 Battle',
                ),
                _buildDrawerItem(
                  NavigationItem.cyberRooms,
                  Icons.forum,
                  'Cyber Rooms',
                ),
                _buildDrawerItem(
                  NavigationItem.cyberCup,
                  Icons.emoji_events,
                  'Cyber Cup',
                ),
                _buildDrawerItem(
                  NavigationItem.storyMode,
                  Icons.menu_book,
                  'Story Mode',
                ),
                _buildDrawerItem(
                  NavigationItem.learningRoadmap,
                  Icons.map,
                  'Learning Roadmap',
                ),
                const Divider(color: Colors.white54),
                _buildDrawerItem(
                  NavigationItem.profile,
                  Icons.person,
                  LocalizationService.get('profile'),
                ),
                _buildDrawerItem(
                  NavigationItem.rankings,
                  Icons.leaderboard,
                  LocalizationService.get('rankings'),
                ),
                _buildDrawerItem(
                  NavigationItem.friends,
                  Icons.people,
                  LocalizationService.get('friends'),
                ),
                _buildDrawerItem(
                  NavigationItem.settings,
                  Icons.settings,
                  LocalizationService.get('settings'),
                ),
              ],
            ),
          ),

          // Sign out button
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: Colors.white, width: 1),
              ),
            ),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _handleSignOut,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red, width: 1),
                ),
                child: Text(
                  LocalizationService.get('sign_out'),
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(NavigationItem item, IconData icon, String label) {
    final isSelected = _selectedNavItem == item;
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Colors.white : Colors.white70,
      ),
      title: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.white70,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedTileColor: Colors.white.withOpacity(0.1),
      onTap: () {
        setState(() => _selectedNavItem = item);
        Navigator.pop(context); // Close drawer
      },
    );
  }

  Widget _buildMainContent() {
    switch (_selectedNavItem) {
      case NavigationItem.categories:
        return _buildCategoriesView();
      case NavigationItem.microChallenges:
        return const MicroChallengesScreen();
      case NavigationItem.simulationLab:
        return const SimulationLabScreen();
      case NavigationItem.cyberBattle:
        return const CyberBattleScreen();
      case NavigationItem.cyberRooms:
        return const CyberRoomsScreen();
      case NavigationItem.cyberCup:
        return const CyberCupScreen();
      case NavigationItem.storyMode:
        return const StoryModeScreen();
      case NavigationItem.learningRoadmap:
        return const LearningRoadmapScreen();
      case NavigationItem.profile:
        return ProfileScreen(
          userProgress: _userProgress,
          onProgressUpdated: _loadUserProgress,
        );
      case NavigationItem.rankings:
        return const LeaderboardScreen();
      case NavigationItem.friends:
        return FriendsScreen(
          friendsService: _friendsService,
          userService: _userService,
        );
      case NavigationItem.settings:
        return const SettingsScreen();
    }
  }

  Widget _buildCategoriesView() {
    final isTurkish = LocalizationService.currentLanguage == AppLanguage.turkish;
    
    return Container(
      padding: const EdgeInsets.all(24),
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('📚', style: TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Text(
                LocalizationService.get('select_category'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildCategoryCard(
                  QuizTopic.cybersecurityTools,
                  '🛡️',
                  LocalizationService.get('cybersecurity_tools'),
                  isTurkish ? 'Penetrasyon testi araçlarını öğren' : 'Learn penetration testing tools',
                ),
                _buildCategoryCard(
                  QuizTopic.terminalCommands,
                  '💻',
                  LocalizationService.get('terminal_commands'),
                  isTurkish ? 'Linux komutlarını öğren' : 'Master Linux commands',
                ),
                _buildCategoryCard(
                  QuizTopic.browserPenetration,
                  '🌐',
                  LocalizationService.get('browser_penetration'),
                  isTurkish ? 'Tarayıcı güvenliği öğren' : 'Learn browser security',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(
    QuizTopic topic,
    String icon,
    String title,
    String description,
  ) {
    return FutureBuilder(
      future: _categoryProgressService.getCategoryProgress(topic),
      builder: (context, snapshot) {
        final categoryProgress = snapshot.data;
        final currentLevel = categoryProgress?.level ?? 1;
        
        return InkWell(
          onTap: () {
            // Auto-assign level based on category progress
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => QuizScreen(
                  topic: topic,
                  level: currentLevel, // Auto-assign current category level
                ),
              ),
            ).then((_) {
              _loadUserProgress();
              setState(() {}); // Refresh category progress
            });
          },
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(12),
              color: Colors.black,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.elasticOut,
                  builder: (context, value, child) {
                    return Transform.scale(
                      scale: value,
                      child: child,
                    );
                  },
                  child: Text(
                    icon,
                    style: const TextStyle(fontSize: 48),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white, width: 1),
                  ),
                  child: Text(
                    '${LocalizationService.get('current_level')}: $currentLevel ⭐',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.black,
      drawer: _buildDrawer(),
      body: Stack(
        children: [
          Row(
            children: [
              // Main content area
              Expanded(
                flex: 2,
                child: Container(
                  color: Colors.black,
                  child: Column(
                    children: [
                      // Top bar with menu button
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: Colors.white, width: 1),
                          ),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.menu, color: Colors.white),
                              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _getScreenTitle(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Main content
                      Expanded(
                        child: _buildMainContent(),
                      ),
                    ],
                  ),
                ),
              ),
              
              // Chat area
              Container(
                width: 300,
                decoration: BoxDecoration(
                  border: Border(
                    left: BorderSide(color: Colors.white, width: 2),
                  ),
                ),
                child: ChatScreen(
                  chatService: _chatService,
                  friendsService: _friendsService,
                  userService: _userService,
                ),
              ),
            ],
          ),
          
          // Achievement notifications (top right)
          Positioned(
            top: 0,
            right: 0,
            child: Column(
              children: _pendingAchievements.map((achievement) {
                return AchievementNotification(
                  achievement: achievement,
                  onDismiss: () => _removeAchievement(achievement),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  String _getScreenTitle() {
    switch (_selectedNavItem) {
      case NavigationItem.categories:
        return LocalizationService.get('categories');
      case NavigationItem.microChallenges:
        return 'Micro Challenges';
      case NavigationItem.simulationLab:
        return 'Simulation Lab';
      case NavigationItem.cyberBattle:
        return '1v1 Battle';
      case NavigationItem.cyberRooms:
        return 'Cyber Rooms';
      case NavigationItem.cyberCup:
        return 'Cyber Cup';
      case NavigationItem.storyMode:
        return 'Story Mode';
      case NavigationItem.learningRoadmap:
        return 'Learning Roadmap';
      case NavigationItem.profile:
        return LocalizationService.get('profile');
      case NavigationItem.rankings:
        return LocalizationService.get('rankings');
      case NavigationItem.friends:
        return LocalizationService.get('friends');
      case NavigationItem.settings:
        return LocalizationService.get('settings');
    }
  }
}
