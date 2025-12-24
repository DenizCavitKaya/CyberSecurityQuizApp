import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage {
  english,
  turkish,
}

class LocalizationService {
  static const String _languageKey = 'app_language';
  static AppLanguage _currentLanguage = AppLanguage.english;

  static AppLanguage get currentLanguage => _currentLanguage;

  // Initialize language from storage
  static Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_languageKey);
    if (languageCode != null) {
      _currentLanguage = languageCode == 'tr' 
          ? AppLanguage.turkish 
          : AppLanguage.english;
    }
  }

  // Set language
  static Future<void> setLanguage(AppLanguage language) async {
    _currentLanguage = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, language == AppLanguage.turkish ? 'tr' : 'en');
  }

  // Get localized string
  static String get(String key) {
    return _translations[_currentLanguage]?[key] ?? key;
  }
}

final Map<AppLanguage, Map<String, String>> _translations = {
  AppLanguage.english: {
    // Navigation
    'categories': 'CATEGORIES',
    'levels': 'LEVELS',
    'profile': 'PROFILE',
    'rankings': 'RANKINGS',
    'friends': 'FRIENDS',
    'sign_out': 'SIGN OUT',
    'select_category': 'SELECT CATEGORY',
    'select_level': 'SELECT LEVEL',
    'level': 'LEVEL',
    'global_chat': 'GLOBAL CHAT',
    'type_message': 'Type a message...',
    'send': 'SEND',
    
    // Profile
    'username': 'USERNAME',
    'gold': 'GOLD',
    'experience': 'EXPERIENCE',
    'questions_answered': 'QUESTIONS ANSWERED',
    'correct_answers': 'CORRECT ANSWERS',
    'accuracy': 'ACCURACY',
    'xp_to_next': 'XP TO NEXT LEVEL',
    
    // Friends
    'add_friend': 'ADD FRIEND',
    'enter_username': 'Enter username...',
    'no_friends': 'NO FRIENDS YET',
    'add_friends_start': 'ADD FRIENDS TO GET STARTED',
    
    // Quiz
    'quiz': 'QUIZ',
    'next_question': 'NEXT QUESTION',
    'finish_quiz': 'FINISH QUIZ',
    'correct': 'CORRECT!',
    'incorrect': 'INCORRECT',
    
    // Achievements
    'achievement_unlocked': 'Achievement Unlocked!',
    'level_up': 'LEVEL UP!',
    'congratulations': 'Congratulations!',
    
    // Settings
    'settings': 'SETTINGS',
    'change_name': 'Change Name',
    'change_email': 'Change Email',
    'change_password': 'Change Password',
    'change_photo': 'Change Photo',
    'language': 'LANGUAGE',
    'english': 'English',
    'turkish': 'Turkish',
    
    // Topics
    'cybersecurity_tools': 'Cybersecurity Tools',
    'terminal_commands': 'Terminal Commands',
    'browser_penetration': 'Browser Penetration Testing',
    'locked': 'LOCKED',
    'unlock_at_level': 'Unlock at Level',
    
    // Chat context menu
    'view_profile': 'View Profile',
    'add_as_friend': 'Add as Friend',
    'view_level': 'View Level',
    
    // Login/Signup
    'login': 'Login',
    'register': 'Register',
    'email': 'Email',
    'password': 'Password',
    'confirm_password': 'Confirm Password',
    'new_user': 'New User?',
    'already_have_account': 'Already have an account?',
    'sign_in': 'Sign In',
    'sign_up': 'Sign Up',
    
    // Leaderboard
    'leaderboard': 'Leaderboard',
    'rank': 'Rank',
    'no_players': 'No Players Yet',
    'be_first': 'Be the First!',
    
    // General
    'cancel': 'Cancel',
    'save': 'Save',
    'update': 'Update',
    'delete': 'Delete',
    'close': 'Close',
    
    // Category levels
    'category_level': 'Category Level',
    'current_level': 'Current Level',
    'next_level': 'Next Level',
    
    // Lock messages
    'unlock_level_required': 'Level {level} required to unlock this category',
    'locked_until_level': 'Locked until Level {level}',
  },
  AppLanguage.turkish: {
    // Navigation
    'categories': 'Kategoriler',
    'levels': 'Seviyeler',
    'profile': 'Profil',
    'rankings': 'Sıralama',
    'friends': 'Arkadaşlar',
    'sign_out': 'Çıkış Yap',
    'select_category': 'Kategori Seç',
    'select_level': 'Seviye Seç',
    'level': 'Seviye',
    'global_chat': 'Genel Sohbet',
    'type_message': 'Mesaj yaz...',
    'send': 'Gönder',
    
    // Profile
    'username': 'Kullanıcı Adı',
    'gold': 'Altın',
    'experience': 'Deneyim',
    'questions_answered': 'Cevaplanan Sorular',
    'correct_answers': 'Doğru Cevaplar',
    'accuracy': 'Doğruluk',
    'xp_to_next': 'Sonraki Seviyeye XP',
    
    // Friends
    'add_friend': 'Arkadaş Ekle',
    'enter_username': 'Kullanıcı adı gir...',
    'no_friends': 'Henüz Arkadaş Yok',
    'add_friends_start': 'Başlamak İçin Arkadaş Ekle',
    
    // Quiz
    'quiz': 'Sınav',
    'next_question': 'Sonraki Soru',
    'finish_quiz': 'Sınavı Bitir',
    'correct': 'Doğru!',
    'incorrect': 'Yanlış',
    
    // Achievements
    'achievement_unlocked': 'Başarı Açıldı!',
    'level_up': 'Seviye Atladınız!',
    'congratulations': 'Tebrikler!',
    
    // Settings
    'settings': 'Ayarlar',
    'change_name': 'İsim Değiştir',
    'change_email': 'E-posta Değiştir',
    'change_password': 'Şifre Değiştir',
    'change_photo': 'Fotoğraf Değiştir',
    'language': 'Dil',
    'english': 'İngilizce',
    'turkish': 'Türkçe',
    
    // Topics
    'cybersecurity_tools': 'Siber Güvenlik Araçları',
    'terminal_commands': 'Terminal Komutları',
    'browser_penetration': 'Tarayıcı Penetrasyon Testi',
    'locked': 'Kilitli',
    'unlock_at_level': 'Seviyede Aç',
    
    // Chat context menu
    'view_profile': 'Profili Görüntüle',
    'add_as_friend': 'Arkadaş Olarak Ekle',
    'view_level': 'Seviyeyi Görüntüle',
    
    // Login/Signup
    'login': 'Giriş Yap',
    'register': 'Kayıt Ol',
    'email': 'E-posta',
    'password': 'Şifre',
    'confirm_password': 'Şifreyi Onayla',
    'new_user': 'Yeni Kullanıcı?',
    'already_have_account': 'Zaten hesabınız var mı?',
    'sign_in': 'Giriş Yap',
    'sign_up': 'Kayıt Ol',
    
    // Leaderboard
    'leaderboard': 'Liderlik Tablosu',
    'rank': 'Sıra',
    'no_players': 'Henüz Oyuncu Yok',
    'be_first': 'İlk Ol!',
    
    // General
    'cancel': 'İptal',
    'save': 'Kaydet',
    'update': 'Güncelle',
    'delete': 'Sil',
    'close': 'Kapat',
    
    // Category levels
    'category_level': 'Kategori Seviyesi',
    'current_level': 'Mevcut Seviye',
    'next_level': 'Sonraki Seviye',
    
    // Lock messages
    'unlock_level_required': 'Bu kategoriyi açmak için Seviye {level} gereklidir',
    'locked_until_level': 'Seviye {level} kadar kilitli',
  },
};
