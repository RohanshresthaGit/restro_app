import 'package:restro_app/features/splash/domain/repositories/splash_repository.dart';

class ServerStatusUsecases {
  final SplashRepository repository;
  ServerStatusUsecases(this.repository);

  Future<bool> call() async {
    final result = await repository.checkServerStatus();
    return result.fold((error) => false, (isServerUp) => isServerUp);
  }
}
