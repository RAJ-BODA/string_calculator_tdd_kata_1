class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    String body = numbers;
    String pattern = r'[,\n]';

    if (numbers.startsWith('//')) {
      final headerEnd = numbers.indexOf('\n');
      final delimiterSpec = numbers.substring(2, headerEnd);
      body = numbers.substring(headerEnd + 1);

      if (delimiterSpec.startsWith('[')) {
        final matches = RegExp(r'\[(.*?)\]').allMatches(delimiterSpec);
        final delimiters =
            matches.map((m) => RegExp.escape(m.group(1)!)).toList();
        pattern = delimiters.join('|');
      } else {
        pattern = RegExp.escape(delimiterSpec);
      }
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
