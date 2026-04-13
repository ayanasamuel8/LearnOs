final mockQuizzesJson = <Map<String, dynamic>>[
  {
    'id': 'quiz_1',
    'courseId': 'course_1',
    'lessonId': 'lesson_1_2',
    'title': 'Chapter 5 Quiz',
    'timeLimitSeconds': 600,
    'questions': [
      {
        'id': 'q1',
        'question':
            'What is the key difference between Stateful and Stateless widgets in Flutter?',
        'options': [
          'Stateful widgets can have animations',
          'Stateful widgets can rebuild when state changes',
          'Stateless widgets use more memory',
          'Stateful widgets are faster to render',
        ],
        'correctIndex': 1,
      },
      {
        'id': 'q2',
        'question': 'Which method is called when setState() is invoked?',
        'options': [
          'initState()',
          'didUpdateWidget()',
          'build()',
          'dispose()',
        ],
        'correctIndex': 2,
      },
      {
        'id': 'q3',
        'question': 'What does the BLoC pattern stand for?',
        'options': [
          'Business Language of Code',
          'Binary Logic of Components',
          'Business Logic Component',
          'Build Layer of Control',
        ],
        'correctIndex': 2,
      },
      {
        'id': 'q4',
        'question': 'Which Riverpod provider is best for async data loading?',
        'options': [
          'StateProvider',
          'NotifierProvider',
          'AsyncNotifierProvider',
          'ChangeNotifierProvider',
        ],
        'correctIndex': 2,
      },
      {
        'id': 'q5',
        'question': 'What is the purpose of the family modifier in Riverpod?',
        'options': [
          'To group related providers together',
          'To create parameterized providers',
          'To share state across widget trees',
          'To override providers in tests',
        ],
        'correctIndex': 1,
      },
    ],
  },
];
