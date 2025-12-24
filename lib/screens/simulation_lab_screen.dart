import 'package:flutter/material.dart';
import '../models/simulation_scenario.dart';
import '../data/simulation_scenarios.dart';
import '../services/user_service.dart';
import '../services/streak_service.dart';
import 'dart:math';

class SimulationLabScreen extends StatefulWidget {
  const SimulationLabScreen({super.key});

  @override
  State<SimulationLabScreen> createState() => _SimulationLabScreenState();
}

class _SimulationLabScreenState extends State<SimulationLabScreen>
    with TickerProviderStateMixin {
  final UserService _userService = UserService();
  final StreakService _streakService = StreakService();
  SimulationScenario? _currentScenario;
  int? _selectedAnswer;
  bool _showResult = false;
  bool _isCorrect = false;
  late AnimationController _successAnimationController;
  late AnimationController _blockAnimationController;
  bool _showBlockAnimation = false;

  @override
  void initState() {
    super.initState();
    _successAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _blockAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _loadRandomScenario();
  }

  @override
  void dispose() {
    _successAnimationController.dispose();
    _blockAnimationController.dispose();
    super.dispose();
  }

  void _loadRandomScenario() {
    setState(() {
      _currentScenario = SimulationScenarios.getRandomScenario();
      _selectedAnswer = null;
      _showResult = false;
      _showBlockAnimation = false;
    });
  }

  Future<void> _submitAnswer(int index) async {
    if (_showResult || _currentScenario == null) return;

    final isCorrect = _currentScenario!.isCorrect(index);
    setState(() {
      _selectedAnswer = index;
      _showResult = true;
      _isCorrect = isCorrect;
    });

    if (isCorrect) {
      // Show success animation
      if (_currentScenario!.type == SimulationType.firewallRule) {
        _showBlockAnimation = true;
        _blockAnimationController.forward();
      } else {
        _successAnimationController.forward();
      }

      await _userService.addExperience(_currentScenario!.xpReward, true);
      await _streakService.updateStreak();
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ Correct! +${_currentScenario!.xpReward} XP 🎉'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_currentScenario == null) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    return Container(
      color: Colors.black,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('🔬', style: TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              const Text(
                'Simulation Lab',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Interactive cybersecurity simulations 🎮',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Scenario Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              _getScenarioIcon(_currentScenario!.type),
                              style: const TextStyle(fontSize: 24),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _currentScenario!.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _currentScenario!.description,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Scenario-specific content
                        _buildScenarioContent(_currentScenario!),
                        const SizedBox(height: 24),
                        // Answer options
                        ...List.generate(
                          _currentScenario!.options.length,
                          (index) => _buildAnswerOption(index),
                        ),
                        // Result
                        if (_showResult) ...[
                          const SizedBox(height: 16),
                          _buildResultDisplay(),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Next Scenario Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _showResult ? _loadRandomScenario : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                      ),
                      child: Text(
                        _showResult ? 'Next Simulation ➡️' : 'Select an answer',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScenarioContent(SimulationScenario scenario) {
    switch (scenario.type) {
      case SimulationType.firewallRule:
        return _buildFirewallScenario(scenario);
      case SimulationType.weakPassword:
        return _buildPasswordScenario(scenario);
      case SimulationType.phishingEmail:
        return _buildPhishingScenario(scenario);
      case SimulationType.wifiConfiguration:
        return _buildWifiScenario(scenario);
    }
  }

  Widget _buildFirewallScenario(SimulationScenario scenario) {
    final data = scenario.scenarioData;
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.red.withOpacity(0.1),
            border: Border.all(color: Colors.red, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.warning, color: Colors.red, size: 24),
                  const SizedBox(width: 8),
                  Text(
                    data['alert'] ?? '',
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                data['message'] ?? '',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontFamily: 'monospace',
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    const Text('Source IP: ', style: TextStyle(color: Colors.white70)),
                    Text(
                      data['sourceIP'] ?? '',
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Text('Port: ', style: TextStyle(color: Colors.white70)),
                    Text(
                      data['targetPort'] ?? '',
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Block Animation
        if (_showBlockAnimation)
          AnimatedBuilder(
            animation: _blockAnimationController,
            builder: (context, child) {
              return Positioned.fill(
                child: Opacity(
                  opacity: _blockAnimationController.value,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Transform.scale(
                        scale: _blockAnimationController.value,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.block, color: Colors.green, size: 48),
                            const SizedBox(height: 8),
                            const Text(
                              'THREAT BLOCKED',
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
      ],
    );
  }

  Widget _buildPasswordScenario(SimulationScenario scenario) {
    final passwords = scenario.scenarioData['passwords'] as List;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Password List:',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...passwords.asMap().entries.map((entry) {
            final index = entry.key;
            final password = entry.value as String;
            final isWeak = password == '12345678' && _showResult && _isCorrect;
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isWeak
                    ? Colors.red.withOpacity(0.3)
                    : Colors.white.withOpacity(0.05),
                border: Border.all(
                  color: isWeak ? Colors.red : Colors.white.withOpacity(0.3),
                  width: isWeak ? 2 : 1,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Text(
                    isWeak ? '❌' : '🔒',
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      password,
                      style: TextStyle(
                        color: isWeak ? Colors.red : Colors.white,
                        fontFamily: 'monospace',
                        fontSize: 14,
                        fontWeight: isWeak ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPhishingScenario(SimulationScenario scenario) {
    final email = scenario.scenarioData['email'] as Map<String, dynamic>;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        border: Border.all(color: Colors.white, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.email, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'From: ${email['from']}',
                      style: TextStyle(
                        color: email['from'].toString().contains('micr0soft')
                            ? Colors.red
                            : Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace',
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Subject: ${email['subject']}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white54, height: 24),
          Text(
            email['body'] ?? '',
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
              fontFamily: 'monospace',
            ),
          ),
          if (_showResult && _isCorrect) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.2),
                border: Border.all(color: Colors.red, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.warning, color: Colors.red, size: 24),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'PHISHING DETECTED',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildWifiScenario(SimulationScenario scenario) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'WiFi Configuration Steps:',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildWifiStep(
            '1. Security Protocol',
            ['WEP', 'WPA', 'WPA2', 'WPA3'],
            'WPA3',
          ),
          const SizedBox(height: 12),
          _buildWifiStep(
            '2. WiFi Password',
            [
              'password123',
              'MyWiFi2024',
              'Kx9#mP2\$vL7@qR4!nT8',
              '12345678',
            ],
            'Kx9#mP2\$vL7@qR4!nT8',
          ),
          const SizedBox(height: 12),
          _buildWifiStep(
            '3. Guest Network',
            ['Allow guest access to main network', 'Isolate guest network'],
            'Isolate guest network',
          ),
        ],
      ),
    );
  }

  Widget _buildWifiStep(String title, List<String> options, String correct) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        ...options.map((option) {
          final isCorrect = option == correct && _showResult && _isCorrect;
          return Container(
            margin: const EdgeInsets.only(bottom: 4),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isCorrect
                  ? Colors.green.withOpacity(0.2)
                  : Colors.white.withOpacity(0.05),
              border: Border.all(
                color: isCorrect ? Colors.green : Colors.white.withOpacity(0.3),
                width: isCorrect ? 2 : 1,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Text(
                  isCorrect ? '✅' : '⚪',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    option,
                    style: TextStyle(
                      color: isCorrect ? Colors.green : Colors.white,
                      fontSize: 12,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildResultDisplay() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 500),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _isCorrect
                    ? Colors.green.withOpacity(0.2)
                    : Colors.red.withOpacity(0.2),
                border: Border.all(
                  color: _isCorrect ? Colors.green : Colors.red,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        _isCorrect ? '✅ Correct!' : '❌ Incorrect',
                        style: TextStyle(
                          color: _isCorrect ? Colors.green : Colors.red,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '💡 ${_currentScenario!.explanation}',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _getScenarioIcon(SimulationType type) {
    switch (type) {
      case SimulationType.firewallRule:
        return '🔥';
      case SimulationType.weakPassword:
        return '🔑';
      case SimulationType.phishingEmail:
        return '📧';
      case SimulationType.wifiConfiguration:
        return '📡';
    }
  }

  Widget _buildAnswerOption(int index) {
    final isSelected = _selectedAnswer == index;
    final isCorrect = _currentScenario!.correctAnswerIndex == index;
    Color? backgroundColor;
    Color? textColor;

    if (_showResult) {
      if (isCorrect) {
        backgroundColor = Colors.green.withOpacity(0.2);
        textColor = Colors.green;
      } else if (isSelected && !isCorrect) {
        backgroundColor = Colors.red.withOpacity(0.2);
        textColor = Colors.red;
      } else {
        backgroundColor = Colors.black;
        textColor = Colors.white.withOpacity(0.5);
      }
    } else {
      backgroundColor = isSelected
          ? Colors.white.withOpacity(0.1)
          : Colors.black;
      textColor = Colors.white;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: _showResult ? null : () => _submitAnswer(index),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: backgroundColor,
            border: Border.all(
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.3),
              width: isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _currentScenario!.options[index],
                  style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
              if (_showResult && isCorrect)
                const Icon(Icons.check_circle, color: Colors.green),
              if (_showResult && isSelected && !isCorrect)
                const Icon(Icons.cancel, color: Colors.red),
            ],
          ),
        ),
      ),
    );
  }
}
