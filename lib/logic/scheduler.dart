enum ReviewButton { again, hard, good, easy }

const double minEase = 1.3;
const double maxEase = 3.0;
const int maxIntervalDays = 180;

class ScheduleResult {
  const ScheduleResult({
    required this.intervalDays,
    required this.ease,
    required this.dueDate,
  });

  final int intervalDays;
  final double ease;
  final String dueDate; 
}


ScheduleResult? schedule({
  required ReviewButton button,
  required int intervalDays,
  required double ease,
  required bool isFirstReview,
  required bool hadAgain,
  required DateTime now,
}) {
  final double rawInterval;
  final double easeChange;

  switch (button) {
    case ReviewButton.again:
      return null;
    case ReviewButton.hard:
      rawInterval = isFirstReview ? 1 : intervalDays * 1.2;
      easeChange = -0.15;
    case ReviewButton.good:
      rawInterval = isFirstReview ? 1 : intervalDays * ease;
      easeChange = 0;
    case ReviewButton.easy:
      rawInterval = isFirstReview ? 4 : intervalDays * ease * 1.3;
      easeChange = 0.15;
  }

  final newInterval = _roundUpDays(rawInterval);

  final rawEase = ease + easeChange - (hadAgain ? 0.2 : 0);
  final newEase =
      _round2(rawEase).clamp(minEase, maxEase).toDouble();

  return ScheduleResult(
    intervalDays: newInterval,
    ease: newEase,
    dueDate: dueDateAfter(now, newInterval),
  );
}


int _roundUpDays(double value) {
  final days = value.ceil();
  return days.clamp(1, maxIntervalDays).toInt();
}

double _round2(double value) => (value * 100).round() / 100;


String dueDateAfter(DateTime now, int days) {
  final d = DateTime(now.year, now.month, now.day + days);
  final month = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '${d.year}-$month-$day';
}