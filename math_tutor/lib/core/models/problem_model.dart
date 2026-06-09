class MathProblem {
  final String id;
  final String question;
  final String? imageUrl;
  final String category;
  final String difficulty;
  final DateTime timestamp;
  final List<SolutionStep>? steps;
  final String? finalAnswer;

  MathProblem({
    required this.id,
    required this.question,
    this.imageUrl,
    required this.category,
    required this.difficulty,
    required this.timestamp,
    this.steps,
    this.finalAnswer,
  });
}

class SolutionStep {
  final int stepNumber;
  final String title;
  final String explanation;
  final String? latexFormula;
  final bool isKeyConcept;

  SolutionStep({
    required this.stepNumber,
    required this.title,
    required this.explanation,
    this.latexFormula,
    this.isKeyConcept = false,
  });
}
