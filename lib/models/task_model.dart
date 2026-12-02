class Task {
  final String id;
  final String title;
  final String course;
  bool isDone;

  Task({
    required this.id,
    required this.title,
    this.course = 'Umum',
    this.isDone = false,
  });

  void toggle() {
    isDone = !isDone;
  }
}
