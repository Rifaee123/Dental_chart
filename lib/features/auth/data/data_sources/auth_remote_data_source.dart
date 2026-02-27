import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  // final Dio dio; login is just a mock for now

  @override
  Future<UserModel> login(String email, String password) async {
    // Mocking API call
    await Future.delayed(const Duration(seconds: 1));
    if (email == "test@test.com" && password == "password") {
      return const UserModel(
        id: "1",
        email: "test@test.com",
        name: "Test User",
      );
    } else {
      throw Exception("Invalid credentials");
    }
  }
}
