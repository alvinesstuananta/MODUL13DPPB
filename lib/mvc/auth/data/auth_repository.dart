import 'package:dio/dio.dart';
import '../../../core/dio_client.dart';
import 'auth_storage.dart';

class AuthRepository {
  Future<void> login(String email, String password) async {
    final response = await DioClient.dio.post(
      '/login',
      data: {'email': email, 'password': password},
    );
    await AuthStorage.saveToken(response.data['token']);
  }

  Future<void> register(String name, String email, String password) async {
    await DioClient.dio.post(
      '/register',
      data: {'name': name, 'email': email, 'password': password},
    );
  }
}
