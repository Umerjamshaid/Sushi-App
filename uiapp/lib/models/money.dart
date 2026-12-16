String formatPaisa(int amountInPaisa) {
  final wholeRupees = (amountInPaisa ~/ 100).abs();
  final paisa = amountInPaisa.remainder(100).abs();
  final sign = amountInPaisa < 0 ? '-' : '';
  return '${sign}Rs. $wholeRupees.${paisa.toString().padLeft(2, '0')}';
}
