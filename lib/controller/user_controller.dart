import 'package:get/get.dart';
import 'package:societybook/model/users.dart';
import 'package:societybook/service/userservice.dart';

class UserController extends GetxController {
  final UserService _service = UserService();

  
  bool isPasswordHidden = true;

  
  void togglePasswordVisibility() {
    isPasswordHidden = !isPasswordHidden;
    update(); 
  }

  
  Future<Map<String, dynamic>> registerUser(User user) async {
    try {
      final response = await _service.registerUser(user);
      return response;
    } catch (e) {
      return {"status": 500, "message": "Registration failed: $e"};
    }
  }

  
  Future<Map<String, dynamic>> loginUser(String email, String password) async {
    try {
      final response = await _service.loginUser(email, password);
      return response;
    } catch (e) {
      return {"status": 500, "message": "Login failed: $e"};
    }
  }
}
