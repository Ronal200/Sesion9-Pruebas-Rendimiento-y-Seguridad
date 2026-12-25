# Wallet UNSAAC

App Flutter para llevar las finanzas personales, desarrollada en el curso Desarrollo de Software II (IF616BIN), UNSAAC, 2026-II.

**Estudiante:** Ronal Franklin Choquenaira Garcia
**Docente:** Mtro. Ing. Yover Collantes Valer

## Sesión 9: pruebas, rendimiento y seguridad

En esta sesión no agregué funciones. Comprobé que la app funcione bien, responda rápido y cuide los datos. El detalle está en el [informe D5](docs/Informe_S9_Wallet_UNSAAC.docx).

## Cómo ejecutar

```bash
flutter pub get
flutter run
```

## Pruebas

| Tipo | Resultado |
|---|---|
| Unitarias y de widget | ✅ 181 aprobadas (10 nuevas) |
| Integración | ✅ 1 aprobada (Samsung SM-A566E, Android 17) |
| Reglas de Firestore | ✅ 14 aprobadas |

```bash
flutter analyze
flutter test
flutter test integration_test/app_test.dart
```

![Análisis](docs/capturas/01_analyze.png)
![Pruebas](docs/capturas/02_test.png)
![Integración](docs/capturas/03_integracion.png)

## Cobertura

Se cubrió el **79 %** del código (2330 de 2949 líneas).

```bash
flutter test --coverage
```

![Pruebas con cobertura](docs/capturas/04_cobertura.png)
![Porcentaje](docs/capturas/10_cobertura_resumen.png)

## Rendimiento

Medí en modo `--profile`, abriendo el Panel y filtrando por Egresos. La app promedió entre 59 y 60 FPS, con algunos frames lentos de más de 27 ms. El frame 1180 fue normal (pintado 1,2 ms y raster 6,1 ms). No pude determinar la causa de los frames lentos, por lo que no apliqué cambios.

![Frames](docs/capturas/frames.png)
![Detalle del frame 1180](docs/capturas/frame_lento.png)

## Seguridad

- ✅ Reglas publicadas y datos separados por usuario
- ✅ Validación de campos
- ✅ Claves privadas solo con `--dart-define`
- ✅ Sin claves visibles en logs ni capturas revisadas
- ❌ Falta confirmar que `.gitignore` excluya `firebase_options.dart`

Compilación ofuscada:

```bash
flutter build apk --release --obfuscate --split-debug-info=build/symbols
```

![Reglas](docs/capturas/05_reglas.png)
![APK](docs/capturas/06_ofuscacion.png)

## Retos

### 1. Pruebas de reglas

Se ejecutan en un emulador, sin tocar la base real. Requieren Node.js, Java y Firebase CLI.

```bash
cd tool/rules_test
npm install
npm test
```

![Pruebas de reglas](docs/capturas/07_reglas_test.png)

### 2. Benchmark del Panel

```bash
flutter test benchmark/dashboard_benchmark_test.dart
```

| Movimientos | Directo | Con compute |
|---|---|---|
| 1 000 | 0,795 ms | 0,86 ms |
| 10 000 | 2,896 ms | 6,159 ms |

No uso `compute` porque fue más lento en ambos casos (medido en PC).

![Benchmark](docs/capturas/11_benchmark.png)

### 3. Escaneo de secretos

```bash
gitleaks detect --source . --redact --verbose
gitleaks dir -v --redact .
```

El historial no tenía fugas. La carpeta dio 11 avisos de claves de cliente de Firebase; excluí esas rutas en `.gitleaks.toml` y el segundo escaneo no mostró avisos. Las claves siguen en los archivos y falta restringirlas.

![Historial](docs/capturas/09_gitleaks.png)
![Antes](docs/capturas/12_gitleaks_dir.png)
![Después](docs/capturas/13_gitleaks_corregido.png)

## Pendientes

| Prioridad | Pendiente |
|---|---|
| Alta | Firmar el APK con una clave propia (hoy usa la de prueba) |
| Media | Encontrar la causa de los frames lentos |
| Media | Restringir las claves de Firebase en Google Cloud |
| Media | Revisión por pares: no tuve un compañero disponible |

## Uso de IA

Usé Claude para generar comandos que me permitan realizar las pruebas necesarias para desarrollar la guía de la sesión 9. También se utilizó para crear el código de benchmark.
