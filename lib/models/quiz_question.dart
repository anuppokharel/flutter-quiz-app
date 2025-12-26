class QuizQuestion {
  const QuizQuestion(this.text, this.answers);

  // Also called properties, Why not method or function? Cause it doesn't got function body
  final String text;
  final List<String> answers;

  List<String> getShuffledAnswers() {
    // List is not only type, but its also a class so we can chain functions
    final shuffledList = List.of(answers);
    shuffledList.shuffle();
    return shuffledList;
  }
}