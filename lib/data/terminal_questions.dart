import '../models/question.dart';
import '../models/quiz_topic.dart';

class TerminalQuestions {
  static List<Question> getQuestions() {
    return [
      // Easy Questions
      Question(
        id: 'term_1',
        question: 'What command lists files in a directory?',
        options: ['ls', 'list', 'dir', 'show'],
        correctAnswerIndex: 0,
        explanation: 'The "ls" command lists files and directories in the current directory.',
        category: 'File Operations',
        topic: QuizTopic.terminalCommands,
        level: 1,
      ),
      Question(
        id: 'term_2',
        question: 'What command changes the current directory?',
        options: ['cd', 'change', 'dir', 'move'],
        correctAnswerIndex: 0,
        explanation: 'The "cd" command changes the current working directory.',
        category: 'Navigation',
        topic: QuizTopic.terminalCommands,
        level: 1,
      ),
      Question(
        id: 'term_3',
        question: 'What command displays the current directory path?',
        options: ['pwd', 'path', 'where', 'location'],
        correctAnswerIndex: 0,
        explanation: 'The "pwd" (print working directory) command shows the full path of the current directory.',
        category: 'Navigation',
        topic: QuizTopic.terminalCommands,
        level: 1,
      ),
      Question(
        id: 'term_4',
        question: 'What command creates a new directory?',
        options: ['mkdir', 'makedir', 'newdir', 'createdir'],
        correctAnswerIndex: 0,
        explanation: 'The "mkdir" command creates a new directory with the specified name.',
        category: 'File Operations',
        topic: QuizTopic.terminalCommands,
        level: 1,
      ),
      Question(
        id: 'term_5',
        question: 'What command removes a file?',
        options: ['rm', 'remove', 'delete', 'del'],
        correctAnswerIndex: 0,
        explanation: 'The "rm" command removes (deletes) files. Use "rm -r" for directories.',
        category: 'File Operations',
        topic: QuizTopic.terminalCommands,
        level: 1,
      ),
      
      // Medium Questions
      Question(
        id: 'term_6',
        question: 'What does "grep -r pattern /path" do?',
        options: [
          'Recursively searches for pattern in files',
          'Removes pattern from files',
          'Replaces pattern in files',
          'Renames files with pattern'
        ],
        correctAnswerIndex: 0,
        explanation: 'The "grep -r" command recursively searches for a pattern in all files within a directory tree.',
        category: 'Text Processing',
        topic: QuizTopic.terminalCommands,
        level: 5,
      ),
      Question(
        id: 'term_7',
        question: 'What does "find /path -name "*.txt" -exec rm {} \\;" do?',
        options: [
          'Finds and deletes all .txt files',
          'Finds and lists .txt files',
          'Finds and copies .txt files',
          'Finds and renames .txt files'
        ],
        correctAnswerIndex: 0,
        explanation: 'This command finds all .txt files in the specified path and executes "rm" (remove) on each one.',
        category: 'File Operations',
        topic: QuizTopic.terminalCommands,
        level: 5,
      ),
      Question(
        id: 'term_8',
        question: 'What does "chmod 755 file" do?',
        options: [
          'Sets read, write, execute for owner; read, execute for others',
          'Sets read-only permissions',
          'Removes all permissions',
          'Sets full permissions for everyone'
        ],
        correctAnswerIndex: 0,
        explanation: '755 means: owner (rwx), group (r-x), others (r-x). 7=rwx, 5=r-x.',
        category: 'Permissions',
        topic: QuizTopic.terminalCommands,
        level: 5,
      ),
      Question(
        id: 'term_9',
        question: 'What does "tar -xzf archive.tar.gz" do?',
        options: [
          'Extracts a gzipped tar archive',
          'Creates a tar archive',
          'Lists contents of archive',
          'Compresses files into archive'
        ],
        correctAnswerIndex: 0,
        explanation: 'The flags: -x (extract), -z (gzip), -f (file) extract a gzipped tar archive.',
        category: 'Archives',
        topic: QuizTopic.terminalCommands,
        level: 5,
      ),
      Question(
        id: 'term_10',
        question: 'What does "ps aux | grep process" do?',
        options: [
          'Lists processes and filters by name',
          'Stops a process',
          'Starts a process',
          'Restarts a process'
        ],
        correctAnswerIndex: 0,
        explanation: 'Lists all processes (ps aux) and pipes the output to grep to filter by process name.',
        category: 'Process Management',
        topic: QuizTopic.terminalCommands,
        level: 5,
      ),
      
      // Hard Questions
      Question(
        id: 'term_11',
        question: 'What does "sed -i \'s/old/new/g\' file" do?',
        options: [
          'Replaces all occurrences of "old" with "new" in file',
          'Searches for "old" in file',
          'Deletes lines containing "old"',
          'Appends "new" to file'
        ],
        correctAnswerIndex: 0,
        explanation: 'sed -i edits in-place, s/old/new/g substitutes all occurrences globally.',
        category: 'Text Processing',
        topic: QuizTopic.terminalCommands,
        level: 10,
      ),
      Question(
        id: 'term_12',
        question: 'What does "awk \'{print \$1, \$3}\' file" do?',
        options: [
          'Prints first and third columns of each line',
          'Prints first and third lines',
          'Prints lines 1-3',
          'Prints first 3 characters'
        ],
        correctAnswerIndex: 0,
        explanation: 'awk processes text files and \$1, \$3 refer to the first and third fields (columns) of each line.',
        category: 'Text Processing',
        topic: QuizTopic.terminalCommands,
        level: 10,
      ),
      Question(
        id: 'term_13',
        question: 'What does "nohup command &" do?',
        options: [
          'Runs command in background, immune to hangups',
          'Runs command with high priority',
          'Runs command only once',
          'Runs command in foreground'
        ],
        correctAnswerIndex: 0,
        explanation: 'nohup makes the command immune to hangups, and & runs it in the background.',
        category: 'Process Management',
        topic: QuizTopic.terminalCommands,
        level: 10,
      ),
      Question(
        id: 'term_14',
        question: 'What does "iptables -A INPUT -p tcp --dport 22 -j ACCEPT" do?',
        options: [
          'Allows incoming TCP connections on port 22',
          'Blocks port 22',
          'Forwards port 22',
          'Monitors port 22'
        ],
        correctAnswerIndex: 0,
        explanation: 'This iptables rule appends (-A) a rule to the INPUT chain allowing TCP traffic to destination port 22 (SSH).',
        category: 'Networking',
        topic: QuizTopic.terminalCommands,
        level: 10,
      ),
      Question(
        id: 'term_15',
        question: 'What does "strace -e trace=open,read command" do?',
        options: [
          'Traces system calls for file operations',
          'Traces network connections',
          'Traces memory usage',
          'Traces CPU usage'
        ],
        correctAnswerIndex: 0,
        explanation: 'strace traces system calls; -e trace=open,read limits to open and read system calls.',
        category: 'System Debugging',
        topic: QuizTopic.terminalCommands,
        level: 10,
      ),
      
      // Additional Easy Questions
      Question(
        id: 'term_16',
        question: 'What command copies files or directories?',
        options: ['cp', 'copy', 'duplicate', 'clone'],
        correctAnswerIndex: 0,
        explanation: 'The "cp" command copies files and directories. Use "cp -r" for recursive copying of directories.',
        category: 'File Operations',
        topic: QuizTopic.terminalCommands,
        level: 1,
      ),
      Question(
        id: 'term_17',
        question: 'What command moves or renames files?',
        options: ['mv', 'move', 'rename', 'shift'],
        correctAnswerIndex: 0,
        explanation: 'The "mv" command moves files to a new location or renames them if the destination is in the same directory.',
        category: 'File Operations',
        topic: QuizTopic.terminalCommands,
        level: 1,
      ),
      Question(
        id: 'term_18',
        question: 'What command displays file contents?',
        options: ['cat', 'read', 'view', 'display'],
        correctAnswerIndex: 0,
        explanation: 'The "cat" command displays the contents of files. It stands for "concatenate".',
        category: 'File Operations',
        topic: QuizTopic.terminalCommands,
        level: 1,
      ),
      Question(
        id: 'term_19',
        question: 'What command shows manual pages for commands?',
        options: ['man', 'help', 'info', 'doc'],
        correctAnswerIndex: 0,
        explanation: 'The "man" command displays manual pages (documentation) for commands and system functions.',
        category: 'Help & Documentation',
        topic: QuizTopic.terminalCommands,
        level: 1,
      ),
      Question(
        id: 'term_20',
        question: 'What command clears the terminal screen?',
        options: ['clear', 'cls', 'reset', 'All of the above'],
        correctAnswerIndex: 3,
        explanation: 'Both "clear" and "reset" clear the terminal. "cls" is a Windows command, but "clear" works on Linux.',
        category: 'Basic Commands',
        topic: QuizTopic.terminalCommands,
        level: 1,
      ),
      
      // Additional Medium Questions
      Question(
        id: 'term_21',
        question: 'What does "chown user:group file" do?',
        options: [
          'Changes file ownership to specified user and group',
          'Changes file permissions',
          'Changes file timestamp',
          'Changes file location'
        ],
        correctAnswerIndex: 0,
        explanation: 'The "chown" command changes the owner and group of files. Format is user:group.',
        category: 'Permissions',
        topic: QuizTopic.terminalCommands,
        level: 5,
      ),
      Question(
        id: 'term_22',
        question: 'What does "tail -f logfile" do?',
        options: [
          'Follows and displays new lines as they are written',
          'Shows first 10 lines',
          'Shows last 10 lines and exits',
          'Filters log entries'
        ],
        correctAnswerIndex: 0,
        explanation: 'The "-f" flag makes tail follow the file, displaying new lines as they are appended in real-time.',
        category: 'File Operations',
        topic: QuizTopic.terminalCommands,
        level: 5,
      ),
      Question(
        id: 'term_23',
        question: 'What does "ssh user@hostname" do?',
        options: [
          'Connects to remote server via Secure Shell',
          'Copies files to remote server',
          'Synchronizes directories',
          'Monitors remote system'
        ],
        correctAnswerIndex: 0,
        explanation: 'SSH (Secure Shell) establishes an encrypted connection to a remote server for secure remote access.',
        category: 'Networking',
        topic: QuizTopic.terminalCommands,
        level: 5,
      ),
      Question(
        id: 'term_24',
        question: 'What does "df -h" display?',
        options: [
          'Disk space usage in human-readable format',
          'Directory file listing',
          'File permissions',
          'System processes'
        ],
        correctAnswerIndex: 0,
        explanation: 'The "df" command shows disk space usage. The "-h" flag displays sizes in human-readable format (KB, MB, GB).',
        category: 'System Information',
        topic: QuizTopic.terminalCommands,
        level: 5,
      ),
      Question(
        id: 'term_25',
        question: 'What does "kill -9 PID" do?',
        options: [
          'Forcefully terminates a process',
          'Suspends a process',
          'Resumes a process',
          'Restarts a process'
        ],
        correctAnswerIndex: 0,
        explanation: 'The "-9" signal (SIGKILL) forcefully terminates a process that cannot be stopped by normal termination signals.',
        category: 'Process Management',
        topic: QuizTopic.terminalCommands,
        level: 5,
      ),
      
      // Additional Hard Questions
      Question(
        id: 'term_26',
        question: r'What does "cut -d: -f1 /etc/passwd" do?',
        options: [
          'Extracts first field (username) from each line using colon delimiter',
          'Cuts file into pieces',
          'Removes first column',
          'Splits file by colon'
        ],
        correctAnswerIndex: 0,
        explanation: 'cut extracts columns from text. -d: sets delimiter to colon, -f1 selects first field, extracting usernames from /etc/passwd.',
        category: 'Text Processing',
        topic: QuizTopic.terminalCommands,
        level: 10,
      ),
      Question(
        id: 'term_27',
        question: 'What does "lsof -i :80" do?',
        options: [
          'Lists processes using port 80',
          'Opens port 80',
          'Closes port 80',
          'Monitors port 80 traffic'
        ],
        correctAnswerIndex: 0,
        explanation: 'lsof lists open files. -i :80 filters to show processes using network port 80.',
        category: 'Networking',
        topic: QuizTopic.terminalCommands,
        level: 10,
      ),
      Question(
        id: 'term_28',
        question: 'What does "xargs -I {} sh -c \'command {}\'" do?',
        options: [
          'Executes command for each input line with placeholder substitution',
          'Executes command once',
          'Executes command in parallel',
          'Executes command conditionally'
        ],
        correctAnswerIndex: 0,
        explanation: 'xargs reads input and executes command. -I {} sets placeholder, sh -c executes shell command with {} replaced by each input line.',
        category: 'Process Management',
        topic: QuizTopic.terminalCommands,
        level: 10,
      ),
      Question(
        id: 'term_29',
        question: 'What does "screen -S session_name" do?',
        options: [
          'Creates a named screen session that can be detached',
          'Screenshots the terminal',
          'Filters screen output',
          'Records terminal session'
        ],
        correctAnswerIndex: 0,
        explanation: 'screen creates a terminal multiplexer session. -S names the session, allowing it to be detached and reattached later.',
        category: 'Process Management',
        topic: QuizTopic.terminalCommands,
        level: 10,
      ),
      Question(
        id: 'term_30',
        question: r'What does "rsync -avz source/ dest/" do?',
        options: [
          'Synchronizes directories with archive, verbose, and compress options',
          'Removes source directory',
          'Renames source to dest',
          'Compares directories only'
        ],
        correctAnswerIndex: 0,
        explanation: 'rsync synchronizes files. -a (archive), -v (verbose), -z (compress) copies source/ to dest/ preserving permissions and compressing data.',
        category: 'File Operations',
        topic: QuizTopic.terminalCommands,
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

