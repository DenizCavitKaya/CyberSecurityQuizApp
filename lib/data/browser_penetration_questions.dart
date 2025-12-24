import '../models/question.dart';
import '../models/quiz_topic.dart';

class BrowserPenetrationQuestions {
  static List<Question> getQuestions() {
    return [
      // Level 1 Questions (Unlocked at Level 1)
      Question(
        id: 'browser_1',
        question: 'What is XSS (Cross-Site Scripting)?',
        options: [
          'A vulnerability that allows injecting malicious scripts',
          'A browser extension',
          'A CSS framework',
          'A JavaScript library'
        ],
        correctAnswerIndex: 0,
        explanation: 'XSS is a security vulnerability that allows attackers to inject malicious scripts into web pages viewed by other users.',
        category: 'Web Security',
        topic: QuizTopic.browserPenetration,
        level: 1,
      ),
      Question(
        id: 'browser_2',
        question: 'What does CSP (Content Security Policy) help prevent?',
        options: [
          'XSS attacks',
          'Slow loading pages',
          'Browser crashes',
          'Memory leaks'
        ],
        correctAnswerIndex: 0,
        explanation: 'Content Security Policy helps prevent XSS attacks by controlling which resources can be loaded and executed.',
        category: 'Web Security',
        topic: QuizTopic.browserPenetration,
        level: 1,
      ),
      Question(
        id: 'browser_3',
        question: 'What is a cookie?',
        options: [
          'Small data stored by websites in the browser',
          'A browser plugin',
          'A type of malware',
          'A network protocol'
        ],
        correctAnswerIndex: 0,
        explanation: 'Cookies are small pieces of data stored by websites in the user\'s browser to remember information.',
        category: 'Browser Basics',
        topic: QuizTopic.browserPenetration,
        level: 1,
      ),
      
      // Level 2 Questions (Unlocked at Level 2)
      Question(
        id: 'browser_4',
        question: 'What is CSRF (Cross-Site Request Forgery)?',
        options: [
          'An attack that tricks users into executing unwanted actions',
          'A browser feature',
          'A security protocol',
          'A JavaScript framework'
        ],
        correctAnswerIndex: 0,
        explanation: 'CSRF is an attack that forces authenticated users to submit a request to a web application.',
        category: 'Web Security',
        topic: QuizTopic.browserPenetration,
        level: 2,
      ),
      Question(
        id: 'browser_5',
        question: 'What does the Same-Origin Policy protect against?',
        options: [
          'Unauthorized access between different origins',
          'Slow internet connections',
          'Browser compatibility issues',
          'Memory usage'
        ],
        correctAnswerIndex: 0,
        explanation: 'Same-Origin Policy prevents scripts from one origin from accessing resources from another origin.',
        category: 'Browser Security',
        topic: QuizTopic.browserPenetration,
        level: 2,
      ),
      
      // Level 3 Questions (Unlocked at Level 3)
      Question(
        id: 'browser_6',
        question: 'What is DOM-based XSS?',
        options: [
          'XSS that manipulates the DOM directly',
          'A type of SQL injection',
          'A browser extension',
          'A CSS technique'
        ],
        correctAnswerIndex: 0,
        explanation: 'DOM-based XSS occurs when the attack payload is executed by modifying the DOM environment.',
        category: 'Web Security',
        topic: QuizTopic.browserPenetration,
        level: 3,
      ),
      Question(
        id: 'browser_7',
        question: 'What is Clickjacking?',
        options: [
          'Tricking users into clicking hidden elements',
          'A browser optimization technique',
          'A JavaScript event',
          'A CSS property'
        ],
        correctAnswerIndex: 0,
        explanation: 'Clickjacking is an attack that tricks users into clicking on something different from what they perceive.',
        category: 'Web Security',
        topic: QuizTopic.browserPenetration,
        level: 3,
      ),
      
      // Level 4 Questions (Unlocked at Level 4)
      Question(
        id: 'browser_8',
        question: 'What does CORS (Cross-Origin Resource Sharing) allow?',
        options: [
          'Controlled cross-origin requests',
          'Unrestricted access to all origins',
          'Blocking all cross-origin requests',
          'Automatic browser updates'
        ],
        correctAnswerIndex: 0,
        explanation: 'CORS allows web servers to specify which origins can access their resources.',
        category: 'Browser Security',
        topic: QuizTopic.browserPenetration,
        level: 4,
      ),
      Question(
        id: 'browser_9',
        question: 'What is a session hijacking attack?',
        options: [
          'Stealing a user\'s session token',
          'Creating a new session',
          'Ending a session early',
          'Renewing a session'
        ],
        correctAnswerIndex: 0,
        explanation: 'Session hijacking involves stealing a user\'s session token to impersonate them.',
        category: 'Web Security',
        topic: QuizTopic.browserPenetration,
        level: 4,
      ),
      
      // Level 5 Questions (Unlocked at Level 5)
      Question(
        id: 'browser_10',
        question: 'What is a Man-in-the-Middle (MITM) attack in browser context?',
        options: [
          'Intercepting communication between browser and server',
          'Blocking browser access',
          'Slowing down browser performance',
          'Changing browser settings'
        ],
        correctAnswerIndex: 0,
        explanation: 'MITM attacks intercept and potentially alter communication between the browser and web server.',
        category: 'Network Security',
        topic: QuizTopic.browserPenetration,
        level: 5,
      ),
      Question(
        id: 'browser_11',
        question: 'What does HTTP Strict Transport Security (HSTS) enforce?',
        options: [
          'HTTPS connections only',
          'HTTP connections only',
          'Mixed content',
          'All protocols'
        ],
        correctAnswerIndex: 0,
        explanation: 'HSTS forces browsers to use HTTPS connections, preventing protocol downgrade attacks.',
        category: 'Browser Security',
        topic: QuizTopic.browserPenetration,
        level: 5,
      ),
      
      // Level 6-10 Questions (Higher difficulty)
      Question(
        id: 'browser_12',
        question: 'What is Subresource Integrity (SRI)?',
        options: [
          'Verifying external resource integrity',
          'A browser cache mechanism',
          'A compression technique',
          'A rendering optimization'
        ],
        correctAnswerIndex: 0,
        explanation: 'SRI allows browsers to verify that external resources haven\'t been tampered with.',
        category: 'Browser Security',
        topic: QuizTopic.browserPenetration,
        level: 6,
      ),
      Question(
        id: 'browser_13',
        question: 'What is a timing attack in browser context?',
        options: [
          'Exploiting time differences in operations',
          'Attacking during specific times',
          'Slowing down browser operations',
          'Synchronizing attacks'
        ],
        correctAnswerIndex: 0,
        explanation: 'Timing attacks exploit variations in execution time to infer sensitive information.',
        category: 'Advanced Security',
        topic: QuizTopic.browserPenetration,
        level: 7,
      ),
      Question(
        id: 'browser_14',
        question: 'What does the Referrer-Policy header control?',
        options: [
          'What referrer information is sent',
          'Browser rendering speed',
          'Cache behavior',
          'Cookie settings'
        ],
        correctAnswerIndex: 0,
        explanation: 'Referrer-Policy controls how much referrer information should be included with requests.',
        category: 'Browser Security',
        topic: QuizTopic.browserPenetration,
        level: 8,
      ),
      Question(
        id: 'browser_15',
        question: 'What is a prototype pollution attack?',
        options: [
          'Modifying JavaScript object prototypes',
          'Polluting browser cache',
          'Filling browser memory',
          'Corrupting browser files'
        ],
        correctAnswerIndex: 0,
        explanation: 'Prototype pollution involves modifying JavaScript object prototypes to inject malicious properties.',
        category: 'Advanced Security',
        topic: QuizTopic.browserPenetration,
        level: 9,
      ),
      Question(
        id: 'browser_16',
        question: 'What is a Spectre-style attack in browsers?',
        options: [
          'Exploiting speculative execution vulnerabilities',
          'Attacking browser extensions',
          'Manipulating browser cache',
          'Hijacking browser processes'
        ],
        correctAnswerIndex: 0,
        explanation: 'Spectre attacks exploit speculative execution in CPUs to leak sensitive data from memory.',
        category: 'Advanced Security',
        topic: QuizTopic.browserPenetration,
        level: 10,
      ),
    ];
  }

  static List<Question> getQuestionsByLevel(int level) {
    return getQuestions().where((q) => q.level <= level).toList();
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



