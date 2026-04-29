// Default entry — mirrors lib/main_dev.dart so `fvm flutter run` Just Works
// when no flavor is specified. For prod/staging builds, target the explicit
// entry files.
import 'package:store_mobile/app/bootstrap.dart';

void main() => bootstrap();
