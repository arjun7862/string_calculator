class NegativeNumberException implements Exception {
  final List<int> negativeNumbers;

  NegativeNumberException(this.negativeNumbers);

  @override
  String toString() {
    return 'negative numbers not allowed ${negativeNumbers.join(',')}';
  }
}
