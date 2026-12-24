import 'package:flutter_test/flutter_test.dart';
import 'package:wallet_unsaac/features/weather/domain/failures/weather_failure.dart';

void main() {
  test('todos los motivos tienen un mensaje no vacío', () {
    for (final reason in WeatherFailureReason.values) {
      expect(WeatherMessages.forReason(reason).trim(), isNotEmpty);
    }
  });

  test('el motivo de red conserva su mensaje', () {
    expect(
      WeatherMessages.forReason(WeatherFailureReason.network),
      WeatherMessages.network,
    );
  });
}
