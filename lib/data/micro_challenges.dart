import '../models/micro_challenge.dart';

class MicroChallenges {
  static List<MicroChallenge> getAllChallenges() {
    return [
      // Log Analysis Challenge
      MicroChallenge(
        id: 'log_1',
        type: ChallengeType.logAnalysis,
        title: 'Suspicious Log Entry',
        description: 'Identify the abnormal request in this log file',
        challengeData: {
          'logContent': '''
2024-01-15 10:23:45 GET /api/users HTTP/1.1 200
2024-01-15 10:24:12 POST /api/login HTTP/1.1 200
2024-01-15 10:25:03 GET /api/admin/delete?id=1;DROP TABLE users-- HTTP/1.1 500
2024-01-15 10:25:45 GET /api/products HTTP/1.1 200
2024-01-15 10:26:12 POST /api/cart HTTP/1.1 200
''',
        },
        options: [
          'The POST /api/login request',
          'The GET /api/admin/delete request with SQL injection',
          'The GET /api/users request',
          'The POST /api/cart request',
        ],
        correctAnswerIndex: 1,
        explanation: 'The suspicious entry contains SQL injection attempt: "id=1;DROP TABLE users--" which is a classic SQL injection pattern.',
        xpReward: 50,
      ),

      // Hash Identification Challenge
      MicroChallenge(
        id: 'hash_1',
        type: ChallengeType.hashIdentification,
        title: 'Hash Algorithm Identification',
        description: 'Identify the hashing algorithm used for this hash',
        challengeData: {
          'hash': '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8',
        },
        options: [
          'MD5',
          'SHA-256',
          'SHA-1',
          'bcrypt',
        ],
        correctAnswerIndex: 1,
        explanation: 'SHA-256 produces 64-character hexadecimal strings (256 bits = 32 bytes = 64 hex chars). This hash matches that pattern.',
        xpReward: 50,
      ),

      // URL Inspection Challenge
      MicroChallenge(
        id: 'url_1',
        type: ChallengeType.urlInspection,
        title: 'Suspicious URL Analysis',
        description: 'What type of vulnerability does this URL demonstrate?',
        challengeData: {
          'url': 'https://example.com/page?id=<script>alert("XSS")</script>',
        },
        options: [
          'SQL Injection',
          'Cross-Site Scripting (XSS)',
          'CSRF Attack',
          'Path Traversal',
        ],
        correctAnswerIndex: 1,
        explanation: 'The URL contains a <script> tag in the id parameter, which is a classic XSS (Cross-Site Scripting) attack pattern.',
        xpReward: 50,
      ),

      // SQL Injection Challenge
      MicroChallenge(
        id: 'sql_1',
        type: ChallengeType.sqlInjection,
        title: 'Safe SQL Input',
        description: 'Which SQL input demonstrates safe, parameterized query practice?',
        challengeData: {
          'scenario': 'A login form that queries: SELECT * FROM users WHERE username = ? AND password = ?',
        },
        options: [
          "admin' OR '1'='1",
          "admin'; DROP TABLE users--",
          "admin",
          "admin' UNION SELECT * FROM passwords--",
        ],
        correctAnswerIndex: 2,
        explanation: 'Using parameterized queries (?) prevents SQL injection. The value "admin" is safely passed as a parameter, not concatenated into the query.',
        xpReward: 50,
      ),

      // Password Analysis Challenge
      MicroChallenge(
        id: 'password_1',
        type: ChallengeType.passwordAnalysis,
        title: 'Weak Password Detection',
        description: 'Which password in this list is the weakest?',
        challengeData: {
          'passwords': [
            'Password123!',
            'MyDog2024',
            'Tr0ub4dor&3',
            'P@ssw0rd',
          ],
        },
        options: [
          'Password123!',
          'MyDog2024',
          'Tr0ub4dor&3',
          'P@ssw0rd',
        ],
        correctAnswerIndex: 1,
        explanation: '"MyDog2024" is weak because it uses common words, predictable patterns, and lacks special characters. It\'s easily guessable.',
        xpReward: 50,
      ),

      // Email Phishing Challenge
      MicroChallenge(
        id: 'phishing_1',
        type: ChallengeType.emailPhishing,
        title: 'Phishing Email Detection',
        description: 'Identify the phishing indicators in this email',
        challengeData: {
          'email': {
            'from': 'support@amaz0n.com',
            'subject': 'URGENT: Verify Your Account',
            'body': 'Click here immediately to verify: http://amaz0n-verify.xyz/login',
          },
        },
        options: [
          'Legitimate email from Amazon',
          'Suspicious: misspelled domain (amaz0n.com), urgency tactics, suspicious link',
          'Legitimate but needs verification',
          'Spam but not phishing',
        ],
        correctAnswerIndex: 1,
        explanation: 'Phishing indicators: misspelled domain (amaz0n vs amazon), urgency language, suspicious external link (amaz0n-verify.xyz).',
        xpReward: 50,
      ),

      // Firewall Configuration Challenge
      MicroChallenge(
        id: 'firewall_1',
        type: ChallengeType.firewallConfig,
        title: 'Secure Firewall Rule',
        description: 'Which firewall rule is the most secure for a web server?',
        challengeData: {
          'scenario': 'Configuring firewall for a web server hosting a public website',
        },
        options: [
          'Allow all traffic from any IP',
          'Allow HTTP (80) and HTTPS (443) from any IP, deny all else',
          'Allow all ports from trusted IPs only',
          'Disable firewall completely',
        ],
        correctAnswerIndex: 1,
        explanation: 'For a public web server, only HTTP (80) and HTTPS (443) should be open to the public. All other ports should be blocked.',
        xpReward: 50,
      ),
    ];
  }

  static MicroChallenge? getRandomChallenge() {
    final challenges = getAllChallenges();
    if (challenges.isEmpty) return null;
    challenges.shuffle();
    return challenges.first;
  }

  static MicroChallenge? getChallengeById(String id) {
    return getAllChallenges().firstWhere(
      (challenge) => challenge.id == id,
      orElse: () => getAllChallenges().first,
    );
  }
}

