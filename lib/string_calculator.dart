class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    String body = numbers;
    String pattern = r'[,\n]';

    if (numbers.startsWith('//')) {
      final headerEnd = numbers.indexOf('\n');
      final delimiter = numbers.substring(2, headerEnd);
      pattern = RegExp.escape(delimiter);
      body = numbers.substring(headerEnd + 1);
    }

    final parts = body.split(RegExp(pattern));
    final values = parts.map(int.parse).where((v) => v <= 1000).toList();

    final negatives = values.where((v) => v < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception('negative numbers not allowed ${negatives.join(',')}');
    }

    return values.reduce((a, b) => a + b);
  }
}