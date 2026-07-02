class AppInitializer {
  static Future<void> init({required String environment}) async {

    if (environment == 'dev') {
      print("Running DEV environment");
      // dev configs
    } else {
      print("Running PROD environment");
      // prod configs
    }

    // Example:
    // await Firebase.initializeApp();
    // setupLocator();
  }
}