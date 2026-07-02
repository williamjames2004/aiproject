import 'main_dev.dart' as dev;
import 'main_prod.dart' as prod;

const String environment = String.fromEnvironment('ENV', defaultValue: 'dev');

void main() {
  if (environment == 'prod') {
    prod.main();
  } else {
    dev.main();
  }
}