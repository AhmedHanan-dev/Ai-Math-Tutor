class SavedAnswer {
  final String id;
  final String question;
  final String? imagePath;
  final String topic;
  final String difficulty;
  final String concept;
  final List<String> steps;
  final String? formula;
  final String answer;
  final List<String> learningTips;
  final DateTime savedAt;
  final String? educationLevel;

  SavedAnswer({
    required this.id,
    required this.question,
    this.imagePath,
    required this.topic,
    required this.difficulty,
    required this.concept,
    required this.steps,
    this.formula,
    required this.answer,
    required this.learningTips,
    required this.savedAt,
    this.educationLevel,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'question': question,
        'imagePath': imagePath,
        'topic': topic,
        'difficulty': difficulty,
        'concept': concept,
        'steps': steps,
        'formula': formula,
        'answer': answer,
        'learningTips': learningTips,
        'savedAt': savedAt.toIso8601String(),
        'educationLevel': educationLevel,
      };

  factory SavedAnswer.fromJson(Map<String, dynamic> json) => SavedAnswer(
        id: json['id'],
        question: json['question'],
        imagePath: json['imagePath'],
        topic: json['topic'],
        difficulty: json['difficulty'],
        concept: json['concept'],
        steps: List<String>.from(json['steps']),
        formula: json['formula'],
        answer: json['answer'],
        learningTips: List<String>.from(json['learningTips']),
        savedAt: DateTime.parse(json['savedAt']),
        educationLevel: json['educationLevel'],
      );
}
