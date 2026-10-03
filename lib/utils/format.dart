/// Formats a PKR amount: 1500 → "Rs 1,500".
String formatRupees(int amount) {
  final negative = amount < 0;
  final digits = amount.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return '${negative ? '-' : ''}Rs $buffer';
}

const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// 2026-10-02 14:05 → "2 Oct 2026, 2:05 PM"
String formatDateTime(DateTime value) {
  final hour12 = value.hour % 12 == 0 ? 12 : value.hour % 12;
  final minute = value.minute.toString().padLeft(2, '0');
  final period = value.hour < 12 ? 'AM' : 'PM';
  return '${value.day} ${_months[value.month - 1]} ${value.year}, '
      '$hour12:$minute $period';
}

/// Normalises text for searching: lower-case, single spaces.
String normalizeForSearch(String value) =>
    value.toLowerCase().replaceAll(RegExp(r'\s+'), ' ').trim();
