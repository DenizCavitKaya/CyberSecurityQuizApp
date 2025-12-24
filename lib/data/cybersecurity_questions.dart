import '../models/question.dart';
import '../models/quiz_topic.dart';

class CybersecurityQuestions {
  static List<Question> getQuestions() {
    return [
      // Easy Questions
      Question(
        id: 'cyber_1',
        question: 'What is Nmap primarily used for?',
        options: [
          'Network scanning and port discovery',
          'Password cracking',
          'File encryption',
          'Email sending'
        ],
        correctAnswerIndex: 0,
        explanation: 'Nmap (Network Mapper) is a network scanning tool used to discover hosts and services on a computer network.',
        category: 'Network Scanning',
        topic: QuizTopic.cybersecurityTools,
        level: 1,
      ),
      Question(
        id: 'cyber_2',
        question: 'What does Wireshark do?',
        options: [
          'Captures and analyzes network packets',
          'Scans for vulnerabilities',
          'Encrypts files',
          'Manages passwords'
        ],
        correctAnswerIndex: 0,
        explanation: 'Wireshark is a network protocol analyzer that captures and displays network packets in real-time.',
        category: 'Network Analysis',
        topic: QuizTopic.cybersecurityTools,
        level: 1,
      ),
      Question(
        id: 'cyber_3',
        question: 'What is Metasploit?',
        options: [
          'A penetration testing framework',
          'A firewall',
          'An antivirus',
          'A VPN service'
        ],
        correctAnswerIndex: 0,
        explanation: 'Metasploit is a penetration testing framework that provides tools for developing and executing exploit code.',
        category: 'Penetration Testing',
        topic: QuizTopic.cybersecurityTools,
        level: 1,
      ),
      Question(
        id: 'cyber_4',
        question: 'What is the primary use of John the Ripper?',
        options: [
          'Password cracking',
          'Network scanning',
          'File encryption',
          'System backup'
        ],
        correctAnswerIndex: 0,
        explanation: 'John the Ripper is a password cracking tool that uses various techniques to crack password hashes.',
        category: 'Password Security',
        topic: QuizTopic.cybersecurityTools,
        level: 1,
      ),
      Question(
        id: 'cyber_5',
        question: 'What does Burp Suite help with?',
        options: [
          'Web application security testing',
          'Network monitoring',
          'System administration',
          'Database management'
        ],
        correctAnswerIndex: 0,
        explanation: 'Burp Suite is an integrated platform for performing security testing of web applications.',
        category: 'Web Security',
        topic: QuizTopic.cybersecurityTools,
        level: 1,
      ),
      
      // Medium Questions
      Question(
        id: 'cyber_6',
        question: 'What is the main purpose of Aircrack-ng?',
        options: [
          'WiFi network security auditing',
          'Email encryption',
          'File compression',
          'System monitoring'
        ],
        correctAnswerIndex: 0,
        explanation: 'Aircrack-ng is a suite of tools for auditing wireless network security, including WEP and WPA/WPA2 cracking.',
        category: 'Wireless Security',
        topic: QuizTopic.cybersecurityTools,
        level: 5,
      ),
      Question(
        id: 'cyber_7',
        question: 'What does SQLmap automate?',
        options: [
          'SQL injection detection and exploitation',
          'Database backup',
          'Query optimization',
          'Data migration'
        ],
        correctAnswerIndex: 0,
        explanation: 'SQLmap is an automated tool for detecting and exploiting SQL injection flaws in web applications.',
        category: 'Web Security',
        topic: QuizTopic.cybersecurityTools,
        level: 5,
      ),
      Question(
        id: 'cyber_8',
        question: 'What is OWASP ZAP used for?',
        options: [
          'Finding security vulnerabilities in web apps',
          'Network packet analysis',
          'System hardening',
          'Log analysis'
        ],
        correctAnswerIndex: 0,
        explanation: 'OWASP ZAP (Zed Attack Proxy) is a security testing tool for finding vulnerabilities in web applications.',
        category: 'Web Security',
        topic: QuizTopic.cybersecurityTools,
        level: 5,
      ),
      Question(
        id: 'cyber_9',
        question: 'What does Hydra specialize in?',
        options: [
          'Brute-force password attacks',
          'Network mapping',
          'File recovery',
          'System optimization'
        ],
        correctAnswerIndex: 0,
        explanation: 'Hydra is a fast network logon cracker that supports multiple protocols for brute-force attacks.',
        category: 'Password Security',
        topic: QuizTopic.cybersecurityTools,
        level: 5,
      ),
      Question(
        id: 'cyber_10',
        question: 'What is the primary function of Nikto?',
        options: [
          'Web server scanning for vulnerabilities',
          'Network traffic analysis',
          'Email security',
          'Database administration'
        ],
        correctAnswerIndex: 0,
        explanation: 'Nikto is a web server scanner that tests for dangerous files, outdated server software, and other issues.',
        category: 'Web Security',
        topic: QuizTopic.cybersecurityTools,
        level: 5,
      ),
      
      // Hard Questions
      Question(
        id: 'cyber_11',
        question: 'What does Cobalt Strike provide?',
        options: [
          'Advanced persistent threat simulation',
          'Network monitoring',
          'File sharing',
          'System backup'
        ],
        correctAnswerIndex: 0,
        explanation: 'Cobalt Strike is a commercial penetration testing tool that simulates advanced persistent threats (APTs).',
        category: 'Penetration Testing',
        topic: QuizTopic.cybersecurityTools,
        level: 10,
      ),
      Question(
        id: 'cyber_12',
        question: 'What is the main use of BloodHound?',
        options: [
          'Active Directory attack path mapping',
          'Network packet capture',
          'System performance monitoring',
          'Database querying'
        ],
        correctAnswerIndex: 0,
        explanation: 'BloodHound uses graph theory to reveal hidden relationships and attack paths in Active Directory environments.',
        category: 'Active Directory',
        topic: QuizTopic.cybersecurityTools,
        level: 10,
      ),
      Question(
        id: 'cyber_13',
        question: 'What does Empire (PowerShell Empire) focus on?',
        options: [
          'Post-exploitation framework using PowerShell',
          'Network scanning',
          'Email security',
          'File encryption'
        ],
        correctAnswerIndex: 0,
        explanation: 'Empire is a post-exploitation framework that uses PowerShell and Python for maintaining access and lateral movement.',
        category: 'Post-Exploitation',
        topic: QuizTopic.cybersecurityTools,
        level: 10,
      ),
      Question(
        id: 'cyber_14',
        question: 'What is the primary purpose of Mimikatz?',
        options: [
          'Extracting plaintext passwords from memory',
          'Network traffic analysis',
          'File system encryption',
          'System logging'
        ],
        correctAnswerIndex: 0,
        explanation: 'Mimikatz is a tool that can extract plaintext passwords, hash, PIN code and kerberos tickets from memory.',
        category: 'Credential Access',
        topic: QuizTopic.cybersecurityTools,
        level: 10,
      ),
      Question(
        id: 'cyber_15',
        question: 'What does Impacket provide?',
        options: [
          'Python classes for network protocol implementation',
          'Network monitoring',
          'System backup',
          'Email encryption'
        ],
        correctAnswerIndex: 0,
        explanation: 'Impacket is a collection of Python classes for working with network protocols, useful for penetration testing.',
        category: 'Network Protocols',
        topic: QuizTopic.cybersecurityTools,
        level: 10,
      ),
      
      // Additional Easy Questions
      Question(
        id: 'cyber_16',
        question: 'What is the primary function of tcpdump?',
        options: [
          'Captures network packets from command line',
          'Scans for open ports',
          'Encrypts network traffic',
          'Monitors system performance'
        ],
        correctAnswerIndex: 0,
        explanation: 'tcpdump is a command-line packet analyzer that captures and displays network packets.',
        category: 'Network Analysis',
        topic: QuizTopic.cybersecurityTools,
        level: 1,
      ),
      Question(
        id: 'cyber_17',
        question: 'What does Hashcat specialize in?',
        options: [
          'Advanced password recovery and cracking',
          'Network scanning',
          'File encryption',
          'System backup'
        ],
        correctAnswerIndex: 0,
        explanation: 'Hashcat is a powerful password recovery tool that supports various hash types and attack modes.',
        category: 'Password Security',
        topic: QuizTopic.cybersecurityTools,
        level: 1,
      ),
      Question(
        id: 'cyber_18',
        question: 'What is the main purpose of Shodan?',
        options: [
          'Search engine for internet-connected devices',
          'Password manager',
          'File sharing service',
          'Email client'
        ],
        correctAnswerIndex: 0,
        explanation: 'Shodan is a search engine that allows users to find specific types of computers and devices connected to the internet.',
        category: 'Reconnaissance',
        topic: QuizTopic.cybersecurityTools,
        level: 1,
      ),
      
      // Additional Medium Questions
      Question(
        id: 'cyber_19',
        question: 'What does Nessus primarily do?',
        options: [
          'Vulnerability scanning and assessment',
          'Network packet capture',
          'File encryption',
          'System monitoring'
        ],
        correctAnswerIndex: 0,
        explanation: 'Nessus is a vulnerability scanner that identifies security vulnerabilities, misconfigurations, and compliance issues.',
        category: 'Vulnerability Assessment',
        topic: QuizTopic.cybersecurityTools,
        level: 5,
      ),
      Question(
        id: 'cyber_20',
        question: 'What is the primary use of Wfuzz?',
        options: [
          'Web application brute-forcing and fuzzing',
          'WiFi password cracking',
          'File compression',
          'System optimization'
        ],
        correctAnswerIndex: 0,
        explanation: 'Wfuzz is a web application brute-forcer that allows for discovering hidden resources and testing for vulnerabilities.',
        category: 'Web Security',
        topic: QuizTopic.cybersecurityTools,
        level: 5,
      ),
      Question(
        id: 'cyber_21',
        question: 'What does Responder focus on?',
        options: [
          'LLMNR, NBT-NS, and MDNS poisoning attacks',
          'Network packet analysis',
          'Email security',
          'Database administration'
        ],
        correctAnswerIndex: 0,
        explanation: 'Responder is a tool that answers LLMNR, NBT-NS, and MDNS queries to capture credentials in Windows networks.',
        category: 'Network Security',
        topic: QuizTopic.cybersecurityTools,
        level: 5,
      ),
      
      // Additional Hard Questions
      Question(
        id: 'cyber_22',
        question: 'What is the main purpose of Covenant?',
        options: [
          'Collaborative .NET command and control framework',
          'Network monitoring',
          'File sharing',
          'System backup'
        ],
        correctAnswerIndex: 0,
        explanation: 'Covenant is a .NET command and control framework that allows red team operators to collaborate and manage implants.',
        category: 'Command & Control',
        topic: QuizTopic.cybersecurityTools,
        level: 10,
      ),
      Question(
        id: 'cyber_23',
        question: 'What does Rubeus specialize in?',
        options: [
          'Kerberos security testing and abuse',
          'Network packet capture',
          'File encryption',
          'System logging'
        ],
        correctAnswerIndex: 0,
        explanation: 'Rubeus is a C# toolset for raw Kerberos interaction and abuse, useful for red team assessments.',
        category: 'Active Directory',
        topic: QuizTopic.cybersecurityTools,
        level: 10,
      ),
      Question(
        id: 'cyber_24',
        question: 'What is the primary function of Sliver?',
        options: [
          'Cross-platform post-exploitation framework',
          'Network scanning',
          'Email security',
          'File compression'
        ],
        correctAnswerIndex: 0,
        explanation: 'Sliver is a cross-platform post-exploitation framework that supports multiple protocols and payload types.',
        category: 'Post-Exploitation',
        topic: QuizTopic.cybersecurityTools,
        level: 10,
      ),
    ];
  }

  static List<Question> getQuestionsByLevel(int level) {
    // Map level to question difficulty range
    // Level 1-3: use level 1 questions, Level 4-6: use level 5, Level 7-10: use level 10
    int questionLevel;
    if (level <= 3) {
      questionLevel = 1;
    } else if (level <= 6) {
      questionLevel = 5;
    } else {
      questionLevel = 10;
    }
    return getQuestions().where((q) => q.level == questionLevel).toList();
  }

  static Question? getRandomQuestion(
    int level,
    List<String> answeredIds,
  ) {
    final questions = getQuestionsByLevel(level);
    final unanswered = questions.where((q) => !answeredIds.contains(q.id)).toList();
    
    if (unanswered.isEmpty) {
      unanswered.addAll(questions);
    }
    
    unanswered.shuffle();
    return unanswered.isNotEmpty ? unanswered.first : null;
  }
}

