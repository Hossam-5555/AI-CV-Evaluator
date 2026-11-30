class InterviewOption {
  const InterviewOption({
    required this.id,
    required this.label,
    required this.text,
  });

  final String id;
  final String label;
  final String text;
}

class InterviewQuestion {
  const InterviewQuestion({
    required this.id,
    required this.index,
    required this.total,
    required this.category,
    required this.prompt,
    required this.options,
    this.audioDurationSeconds = 32,
  });

  final String id;
  final int index;
  final int total;
  final String category;
  final String prompt;
  final List<InterviewOption> options;
  final int audioDurationSeconds;
}
