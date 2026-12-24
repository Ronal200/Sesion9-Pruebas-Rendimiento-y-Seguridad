import 'package:flutter_test/flutter_test.dart';
import 'package:wallet_unsaac/features/dashboard/domain/entities/dashboard_data.dart';
import 'package:wallet_unsaac/features/wallet/domain/entities/movement.dart';
import 'package:wallet_unsaac/features/wallet/domain/entities/wallet_summary.dart';

Movement _movement(String id, double amount, MovementType type) => Movement(
  id: id,
  title: 'Movimiento $id',
  category: 'Prueba',
  amount: amount,
  type: type,
  date: DateTime(2026, 12, 1),
);

void main() {
  test('un filtro sin coincidencias devuelve un panel vacío', () {
    final summary = WalletSummary(
      movements: [_movement('1', 100, MovementType.income)],
    );
    final data = DashboardCalculator.build(
      summary,
      type: MovementType.expense,
    );
    expect(data.isEmpty, isTrue);
    expect(data.balance, 0);
    expect(data.byMonth, isEmpty);
  });

  test('los egresos mayores que los ingresos dan saldo negativo', () {
    final summary = WalletSummary(
      movements: [
        _movement('1', 100, MovementType.income),
        _movement('2', 300, MovementType.expense),
      ],
    );
    expect(DashboardCalculator.build(summary).balance, -200);
  });
}
