class QuestionsService {
  final List<Map<String, dynamic>> _questions = [
    {
      'questionText':
          'Which keyword is used to declare a constant compile-time variable in Dart?',
      'answers': [
        {'text': 'final', 'isCorrect': false},
        {'text': 'var', 'isCorrect': false},
        {'text': 'const', 'isCorrect': true},
        {'text': 'static', 'isCorrect': false},
      ],
    },
    {
      'questionText': 'What is the correct way to define a function in Dart?',
      'answers': [
        {'text': 'function myFunc() {}', 'isCorrect': false},
        {'text': 'void myFunc() {}', 'isCorrect': true},
        {'text': 'def myFunc() {}', 'isCorrect': false},
        {'text': 'func myFunc() {}', 'isCorrect': false},
      ],
    },
    {
      'questionText':
          'Which collection type in Dart stores unique values only?',
      'answers': [
        {'text': 'List', 'isCorrect': false},
        {'text': 'Map', 'isCorrect': false},
        {'text': 'Set', 'isCorrect': true},
        {'text': 'Queue', 'isCorrect': false},
      ],
    },
    {
      'questionText':
          'What is the output type of this expression? var x = truefalse / 3;',
      'answers': [
        {'text': 'int', 'isCorrect': false},
        {'text': 'double', 'isCorrect': true},
        {'text': 'num', 'isCorrect': false},
        {'text': 'String', 'isCorrect': false},
      ],
    },
    {
      'questionText':
          'Which keyword is used for asynchronous programming in Dart?',
      'answers': [
        {'text': 'await', 'isCorrect': false},
        {'text': 'async', 'isCorrect': false},
        {'text': 'future', 'isCorrect': false},
        {'text': 'Both A and B', 'isCorrect': true},
      ],
    },
    {
      'questionText': 'How do you declare a nullable variable in Dart?',
      'answers': [
        {'text': 'int value;', 'isCorrect': false},
        {'text': 'int? value;', 'isCorrect': true},
        {'text': 'nullable int value;', 'isCorrect': false},
        {'text': 'int! value;', 'isCorrect': false},
      ],
    },
    {
      'questionText': 'Which operator is used for null-aware access in Dart?',
      'answers': [
        {'text': '?.', 'isCorrect': true},
        {'text': '!!', 'isCorrect': false},
        {'text': '??=', 'isCorrect': false},
        {'text': '::', 'isCorrect': false},
      ],
    },
    {
      'questionText':
          'What is the default access level for class members in Dart?',
      'answers': [
        {'text': 'Private', 'isCorrect': false},
        {'text': 'Public', 'isCorrect': true},
        {'text': 'Protected', 'isCorrect': false},
        {'text': 'Internal', 'isCorrect': false},
      ],
    },
    {
      'questionText': 'Which of the following creates a growable list in Dart?',
      'answers': [
        {'text': 'List.fixed(5)', 'isCorrect': false},
        {'text': 'List<int>.empty()', 'isCorrect': false},
        {'text': '[]', 'isCorrect': true},
        {'text': 'const []', 'isCorrect': false},
      ],
    },
  ];

  List<Map<String, dynamic>> get questions => _questions;
}
