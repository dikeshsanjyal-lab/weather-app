
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:weather/auth_service.dart';
import 'package:weather/costum_text_field.dart';
import 'package:weather/main_screen.dart';
import 'package:weather/signin_screen.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _fromKey = GlobalKey<FormState>();
  final AuthService service = AuthService();

  bool isLoading = false;

  void handleForm() async {
    setState(() {
      isLoading = true;
    });
    if (_fromKey.currentState!.validate()) {
      String result = await service.login(
        email: emailController.text,
        password: passwordController.text,
      );
      if (result == 'success') {
        Get.snackbar('success', 'Login Successful');
        debugPrint('Login Successful');
        Get.to(() => MainScreen());
      } else {
        Get.snackbar('error', ' signup Failed');
        debugPrint('Login Failed');
      }
      setState(() {
        isLoading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login screen')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _fromKey,
          child: Column(
            children: [
              CustomTextFiled(
                hintText: 'Email',
                prefixIcon: Icons.person,
                controller: emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email is required ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              CustomTextFiled(
                hintText: 'Password',
                prefixIcon: Icons.lock,
                controller: passwordController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'for security passwort is required  ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: isLoading ? null : handleForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: isLoading
                      ? SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.green,
                      strokeWidth: 2,
                    ),
                  )
                      : Text('Login'),
                ),
              ),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      String result = await service.signInWithGoogle();

                      if (result == "success") {
                        Get.snackbar("Success", "Google Login Successful");
                        Get.offAll(() => MainScreen());
                      } else {
                        Get.snackbar("Error", result);
                      }
                    },
                    icon: const Icon(
                      Icons.g_mobiledata,
                      size: 30,
                    ),
                    label: const Text(
                      "Continue with Google",
                      style: TextStyle(fontSize: 16),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      side: const BorderSide(color: Colors.grey),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 20,
                      ),
                    ),
                  ),



              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don'thave an account? "),
                  TextButton(
                    onPressed: () => Get.to(() => Signup()),
                    child: Text('Signup'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
