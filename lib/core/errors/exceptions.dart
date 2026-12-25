class CustomExcepation implements Exception {
  final String message;

  CustomExcepation({required this.message});

  @override
  String toString() {

    return message;
  }
}
