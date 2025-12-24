import '../models/simulation_scenario.dart';

class SimulationScenarios {
  static List<SimulationScenario> getAllScenarios() {
    return [
      // Firewall Rule Selection
      SimulationScenario(
        id: 'firewall_1',
        type: SimulationType.firewallRule,
        title: 'Firewall Rule Selection',
        description: 'Block suspicious inbound traffic',
        scenarioData: {
          'alert': 'Security Alert: Suspicious inbound traffic detected',
          'sourceIP': '192.168.45.67',
          'targetPort': '23 (Telnet)',
          'message': 'Inbound connection attempt from 192.168.45.67 on port 23 (Telnet). Telnet is outdated and insecure.',
        },
        options: [
          'Allow all traffic from this IP',
          'Block inbound traffic on port 23 from 192.168.45.67',
          'Block all outbound traffic',
          'Ignore the alert',
        ],
        correctAnswerIndex: 1,
        explanation: 'Correct! Blocking inbound traffic on port 23 from the suspicious IP prevents the potential threat while maintaining network functionality. Telnet should be blocked as it\'s insecure.',
        xpReward: 75,
      ),

      // Weak Password Identification
      SimulationScenario(
        id: 'password_1',
        type: SimulationType.weakPassword,
        title: 'Weak Password Identification',
        description: 'Identify the weakest password',
        scenarioData: {
          'passwords': [
            'Tr0ub4dor&3',
            'P@ssw0rd2024!',
            'MySecurePass123',
            '12345678',
          ],
        },
        options: [
          'Tr0ub4dor&3',
          'P@ssw0rd2024!',
          'MySecurePass123',
          '12345678',
        ],
        correctAnswerIndex: 3,
        explanation: 'Correct! "12345678" is extremely weak - it\'s a common, predictable pattern with no complexity. It can be brute-forced in seconds. Strong passwords need length, complexity, and unpredictability.',
        xpReward: 75,
      ),

      // Phishing Email Detection
      SimulationScenario(
        id: 'phishing_1',
        type: SimulationType.phishingEmail,
        title: 'Phishing Email Detection',
        description: 'Identify the phishing attempt',
        scenarioData: {
          'email': {
            'from': 'security@micr0soft.com',
            'subject': 'URGENT: Verify Your Account Immediately',
            'body': 'Your Microsoft account has been compromised. Click here immediately to verify your identity: http://micr0soft-verify.xyz/login',
            'timestamp': '2 minutes ago',
          },
        },
        options: [
          'Legitimate email from Microsoft',
          'Phishing email - deceptive domain (micr0soft.com), urgency tactics, suspicious link',
          'Spam but not phishing',
          'Legitimate but needs verification',
        ],
        correctAnswerIndex: 1,
        explanation: 'Correct! Red flags: deceptive domain (micr0soft.com uses "0" instead of "o"), urgent language pressuring action, suspicious external link (micr0soft-verify.xyz). Always verify sender domains carefully.',
        xpReward: 75,
      ),

      // WiFi Configuration
      SimulationScenario(
        id: 'wifi_1',
        type: SimulationType.wifiConfiguration,
        title: 'Secure WiFi Configuration',
        description: 'Configure a secure wireless network',
        scenarioData: {
          'step': 'all', // Shows all steps
          'securityProtocols': ['WEP', 'WPA', 'WPA2', 'WPA3'],
          'passwords': [
            'password123',
            'MyWiFi2024',
            'Kx9#mP2\$vL7@qR4!nT8',
            '12345678',
          ],
          'guestNetwork': true,
        },
        options: [
          'WPA2, password123, allow guest access',
          'WPA3, Kx9#mP2\$vL7@qR4!nT8, isolate guest network',
          'WEP, MyWiFi2024, allow guest access',
          'WPA, 12345678, isolate guest network',
        ],
        correctAnswerIndex: 1,
        explanation: 'Correct! WPA3 is the most secure protocol. A long, complex password with symbols prevents brute-force attacks. Isolating guest networks prevents lateral movement if a guest device is compromised.',
        xpReward: 75,
      ),
    ];
  }

  static SimulationScenario? getRandomScenario() {
    final scenarios = getAllScenarios();
    if (scenarios.isEmpty) return null;
    scenarios.shuffle();
    return scenarios.first;
  }

  static SimulationScenario? getScenarioById(String id) {
    return getAllScenarios().firstWhere(
      (scenario) => scenario.id == id,
      orElse: () => getAllScenarios().first,
    );
  }
}

