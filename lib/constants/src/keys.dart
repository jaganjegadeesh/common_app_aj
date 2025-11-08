import 'package:flutter_dotenv/flutter_dotenv.dart';

class Keys {
  static String get serviceAccount => dotenv.env['SERVICE_ACCOUNT'] ?? "";
}
