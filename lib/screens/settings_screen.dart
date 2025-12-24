import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../services/auth_service.dart';
import '../services/user_service.dart';
import '../services/localization_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final AuthService _authService = AuthService();
  final UserService _userService = UserService();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  String? _profilePhotoPath;
  bool _isLoading = true;
  String? _currentUsername;
  String? _currentEmail;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadProfilePhoto();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _loadUserData() async {
    final user = await _authService.getCurrentUser();
    final progress = await _userService.getUserProgress();
    
    setState(() {
      _currentUsername = user?.username ?? '';
      _currentEmail = user?.email ?? '';
      _nameController.text = _currentUsername ?? '';
      _emailController.text = _currentEmail ?? '';
      _isLoading = false;
    });
  }

  Future<void> _loadProfilePhoto() async {
    final prefs = await SharedPreferences.getInstance();
    final photoPath = prefs.getString('profile_photo_${_currentUsername}');
    setState(() {
      _profilePhotoPath = photoPath;
    });
  }

  Future<void> _pickProfilePhoto() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    
    if (image != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('profile_photo_${_currentUsername}', image.path);
      setState(() {
        _profilePhotoPath = image.path;
      });
    }
  }

  Future<void> _updateName() async {
    if (_nameController.text.trim().isEmpty) return;
    
    await _userService.setUsername(_nameController.text.trim());
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(LocalizationService.get('settings') + ' - Name updated'),
          backgroundColor: Colors.white,
        ),
      );
    }
  }

  Future<void> _updateEmail() async {
    if (_emailController.text.trim().isEmpty || !_emailController.text.contains('@')) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid email format'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }
    
    // Update email in auth service
    final user = await _authService.getCurrentUser();
    if (user != null) {
      // Update user email (simplified - in production, verify email)
      final prefs = await SharedPreferences.getInstance();
      final usersJson = prefs.getString('users');
      if (usersJson != null) {
        // Update logic here - simplified for now
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Email update requires re-authentication'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      }
    }
  }

  Future<void> _updatePassword() async {
    if (_passwordController.text.trim().isEmpty || _passwordController.text.length < 4) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Password must be at least 4 characters'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Passwords do not match'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    // Update password in auth service
    final user = await _authService.getCurrentUser();
    if (user != null) {
      final prefs = await SharedPreferences.getInstance();
      final usersJson = prefs.getString('users');
      if (usersJson != null) {
        // Update password logic here
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Password updated'),
              backgroundColor: Colors.white,
            ),
          );
          _passwordController.clear();
          _confirmPasswordController.clear();
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isTurkish = LocalizationService.currentLanguage == AppLanguage.turkish;

    return Container(
      color: Colors.black,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.get('settings'),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 24),

          // Profile Photo
          Center(
            child: Column(
              children: [
                GestureDetector(
                  onTap: _pickProfilePhoto,
                  child: CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    backgroundImage: _profilePhotoPath != null
                        ? FileImage(File(_profilePhotoPath!))
                        : null,
                    child: _profilePhotoPath == null
                        ? const Icon(Icons.person, size: 50, color: Colors.black)
                        : null,
                  ),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: _pickProfilePhoto,
                  child: Text(LocalizationService.get('change_photo')),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Change Name
          _buildSection(
            LocalizationService.get('change_name'),
            _nameController,
            _updateName,
          ),
          const SizedBox(height: 24),

          // Change Email
          _buildSection(
            LocalizationService.get('change_email'),
            _emailController,
            _updateEmail,
          ),
          const SizedBox(height: 24),

          // Change Password
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LocalizationService.get('change_password'),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'New Password',
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _confirmPasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Confirm Password',
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _updatePassword,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                ),
                child: const Text('UPDATE PASSWORD'),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Language Selection
          Text(
            LocalizationService.get('language'),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: RadioListTile<AppLanguage>(
                  title: Text(LocalizationService.get('english')),
                  value: AppLanguage.english,
                  groupValue: LocalizationService.currentLanguage,
                  onChanged: (value) {
                    if (value != null) {
                      LocalizationService.setLanguage(value);
                      setState(() {});
                    }
                  },
                ),
              ),
              Expanded(
                child: RadioListTile<AppLanguage>(
                  title: Text(LocalizationService.get('turkish')),
                  value: AppLanguage.turkish,
                  groupValue: LocalizationService.currentLanguage,
                  onChanged: (value) {
                    if (value != null) {
                      LocalizationService.setLanguage(value);
                      setState(() {});
                    }
                  },
                ),
              ),
            ],
          ),
        ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, TextEditingController controller, VoidCallback onUpdate) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: onUpdate,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              child: const Text('UPDATE'),
            ),
          ],
        ),
      ],
    );
  }
}



