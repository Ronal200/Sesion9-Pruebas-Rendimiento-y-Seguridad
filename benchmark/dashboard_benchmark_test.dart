import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wallet_unsaac/features/dashboard/domain/entities/dashboard_data.dart';
import 'package:wallet_unsaac/features/wallet/domain/entities/movement.dart';
import 'package:wallet_unsaac/features/wallet/domain/entities/wallet_summary.dart';

WalletSummary _generate(int count) => WalletSummary(
  movements: List.generate(
    count,
    (i) => Movement(
      id: '$i',
      title: 'Movimiento $i',
      category: 'Categoría ${i % 8}',
      amount: (i % 500) + 1,
      type: i.isEven ? MovementType.income : MovementType.expense,
      date: DateTime(2026, (i % 12) + 1, (i % 28) + 1),
    ),
  ),
);

DashboardData _build(WalletSummary summary) =>
    DashboardCalculator.build(summary);

Future<double> _medianMs(Future<void> Function() action) async {
  // Calentamiento previo, no se mide.
  for (var i = 0; i < 5; i++) {
    await action();
  }
  final times = <int>[];
  for (var i = 0; i < 21; i++) {
    final watch = Stopwatch()..start();
    await action();
    times.add(watch.elapsedMicroseconds);
  }
  times.sort();
  return times[times.length ~/ 2] / 1000;
}

void main() {
  for (final count in [1000, 10000]) {
    test('benchmark del panel con $count movimientos', () async {
      final summary = _generate(count);
      final direct = await _medianMs(() async => _build(summary));
      final isolated = await _medianMs(() async {
        await compute(_build, summary);
      });
      debugPrint('$count | directo: $direct ms | compute: $isolated ms');
      expect(_build(summary).movementCount, count);
    });
  }
}
