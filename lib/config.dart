import 'package:flutter/services.dart';

enum Server { uat, prod }

class Config {
  static Server get server =>
      appFlavor == 'uat' ? Server.uat : Server.prod;

  static String get baseUrl => server == Server.uat
      ? 'https://uat.example.com/api'
      : 'https://prod.example.com/api';
}