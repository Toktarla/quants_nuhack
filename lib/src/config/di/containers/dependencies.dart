import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Dependencies container
base class Dependencies {
  Dependencies();

  late final DeviceInfoPlugin deviceInfo;

  late final SharedPreferences sharedPreferences;

  late final Dio dio;
}
