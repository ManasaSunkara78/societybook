import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:societybook/constants/button.dart';
import 'package:societybook/controller/user_controller.dart';
import 'package:societybook/views/dashboard.dart';
import 'package:societybook/views/registerform.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    final _emailController = TextEditingController();
    final _passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Login")), 
      body: GetBuilder<UserController>(
        builder: (controller) => Center(
          child: Container(
            width: 300,
            height: 600,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                 
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(labelText: "Email"),
                    //suffixIcon: Icons.military_tech_rounded)
                    //,
                    validator: (val) =>
                        val!.isEmpty ? "Please enter email" : null,
                  ),

                  const SizedBox(height: 16),

                 
                  TextFormField(
                    controller: _passwordController,
                    obscureText: controller.isPasswordHidden,
                    decoration: InputDecoration(
                      labelText: "Password",
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isPasswordHidden
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: controller.togglePasswordVisibility,
                      ),
                    ),
                    validator: (val) =>
                        val!.isEmpty ? "Please enter password" : null,
                  ),

                  const SizedBox(height: 25),

                  // 🔹 Login Button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final response = await controller.loginUser(
                          _emailController.text.trim(),
                          _passwordController.text.trim(),
                        );

                        // ✅ Show snackbar
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                                Text(response['message'] ?? 'Unknown error'),
                          ),
                        );

                        // ✅ Navigate based on status
                        if (response['status'] == 200) {
                          Get.offAll(() => DashboardPage());
                        } else if (response['status'] == 404) {
                          Get.to(() => const RegisterPage());
                        }
                      }
                    },
                    child: const Text("Login"),
                  ),

                  const SizedBox(height: 20),

                  // 🔹 Register Button (Common Button)
                  CommonButton(
                    text: "Register",
                    color: Colors.blue,
                    onPressed: () {
                      Get.to(() => const RegisterPage());
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      backgroundColor: Colors.grey,
    );
  }
}
