import 'package:flutter/material.dart';

enum Flavor { dev, staging, prod }

class FlavorConfig {
  final String appName;
  final String baseUrl;
  final Flavor flavor;
  final Color accentColor;

  static late FlavorConfig _instance;

  static FlavorConfig get instance => _instance;

  factory FlavorConfig({
    required String appName,
    required String baseUrl,
    required Flavor flavor,
    Color accentColor = Colors.deepPurple,
  }) {
    _instance = FlavorConfig._internal(appName, baseUrl, flavor, accentColor);
    return _instance;
  }

  FlavorConfig._internal(this.appName, this.baseUrl, this.flavor, this.accentColor);

  static bool isProd() => _instance.flavor == Flavor.prod;
  static bool isDev() => _instance.flavor == Flavor.dev;
  static bool isStaging() => _instance.flavor == Flavor.staging;

  @override
  String toString() =>
      'FlavorConfig(appName: $appName, baseUrl: $baseUrl, flavor: $flavor)';
}
