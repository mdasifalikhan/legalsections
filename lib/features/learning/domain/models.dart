class LegalLesson {
  final String id;
  final String title;
  final String subtitle;
  final String introduction;
  final List<CoreConcept> coreConcepts;
  final String practicalExplanation;
  final List<LegalExample> examples;
  final String realWorldUsage;
  final String? draftTitle;
  final String? draftTemplate;
  final List<String> bestPractices;
  final List<String> commonMistakes;
  final String summary;

  const LegalLesson({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.introduction,
    required this.coreConcepts,
    required this.practicalExplanation,
    required this.examples,
    required this.realWorldUsage,
    this.draftTitle,
    this.draftTemplate,
    required this.bestPractices,
    required this.commonMistakes,
    required this.summary,
  });
}

class CoreConcept {
  final String conceptName;
  final String explanation;
  final String? subSectionCode; // e.g. "Section 101 BNS"

  const CoreConcept({
    required this.conceptName,
    required this.explanation,
    this.subSectionCode,
  });
}

class LegalExample {
  final String scenario;
  final String legalOutcome;
  final String legalExplanation;

  const LegalExample({
    required this.scenario,
    required this.legalOutcome,
    required this.legalExplanation,
  });
}

enum ModuleDifficulty {
  beginner,
  intermediate,
  advanced
}

class LegalModule {
  final String id;
  final String title;
  final String description;
  final String category; // e.g., "Constitutional Law", "Criminal Law"
  final ModuleDifficulty difficulty;
  final List<LegalLesson> lessons;
  final LegalQuiz quiz;

  const LegalModule({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.difficulty,
    required this.lessons,
    required this.quiz,
  });
}

class QuizQuestion {
  final String id;
  final String questionText;
  final List<String> options;
  final int correctOptionIndex;
  final String explanation;

  const QuizQuestion({
    required this.id,
    required this.questionText,
    required this.options,
    required this.correctOptionIndex,
    required this.explanation,
  });
}

class LegalQuiz {
  final String id;
  final String title;
  final List<QuizQuestion> questions;

  const LegalQuiz({
    required this.id,
    required this.title,
    required this.questions,
  });
}

class InterviewQuestion {
  final String id;
  final String question;
  final String answer;
  final String category;
  final ModuleDifficulty level;

  const InterviewQuestion({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
    required this.level,
  });
}

class ProjectShowcase {
  final String id;
  final String title;
  final String description;
  final ModuleDifficulty difficulty;
  final String timeEstimate;
  final String architectureExplanation; // Explain procedural steps as an architecture
  final List<String> legalFlowSteps; // Logical steps in order
  final String? documentTitle;
  final String? documentTemplate;

  const ProjectShowcase({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.timeEstimate,
    required this.architectureExplanation,
    required this.legalFlowSteps,
    this.documentTitle,
    this.documentTemplate,
  });
}
