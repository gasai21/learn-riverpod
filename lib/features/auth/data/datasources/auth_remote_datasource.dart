import 'package:myapp/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  // final Dio _dio; // inject dari provider
  
  @override
  Future<UserModel> login(String email, String password) async {
    // Simulasi API call
    await Future.delayed(const Duration(seconds: 2));
    
    if (email == 'user@example.com' && password == 'password') {
      return UserModel(
        id: '1',
        name: 'John Doe',
        email: email,
      );
    }
    throw Exception('Invalid credentials');
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(seconds: 1));
  }
}