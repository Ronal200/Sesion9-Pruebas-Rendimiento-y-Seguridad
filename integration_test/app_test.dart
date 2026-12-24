import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:wallet_unsaac/app.dart';
import 'package:wallet_unsaac/core/config/firebase_status.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('flujo de acceso, billetera y panel', (tester) async {
    await tester.pumpWidget(
      const WalletApp(firebaseStatus: FirebaseStatus.notConfigured()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Inicia sesión'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('login_email')),
      'demo@unsaac.edu.pe',
    );
    await tester.enterText(
      find.byKey(const Key('login_password')),
      'UNSAAC2026!',
    );
    await tester.tap(find.byKey(const Key('login_submit')));
    await tester.pumpAndSettle();

    expect(find.text('Saldo disponible'), findsOneWidget);

    await tester.tap(find.text('Panel').last);
    await tester.pumpAndSettle();

    expect(find.text('Distribución por categoría'), findsOneWidget);
    expect(find.text('Ingresos y egresos por mes'), findsOneWidget);
  });
}

