class QuizQuestion {
  const QuizQuestion({
    required this.fileName,
    required this.code,
    required this.question,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });

  final String fileName;
  final String code;
  final String question;
  final List<String> options;
  final int answerIndex;
  final String explanation;
}

class EssayQuestion {
  const EssayQuestion({
    required this.code,
    required this.question,
    required this.answerKey,
    required this.explanation,
  });

  final String code;
  final String question;
  final String answerKey;
  final String explanation;
}

class FlashCard {
  const FlashCard({required this.question, required this.answer});

  final String question;
  final String answer;
}

class StudyMaterial {
  const StudyMaterial({required this.code, required this.title, required this.subtitle});

  final String code;
  final String title;
  final String subtitle;
}

class QuizModel {
  const QuizModel({required this.title, required this.description});

  final String title;
  final String description;
}

