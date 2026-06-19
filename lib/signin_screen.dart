

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather/auth_service.dart';
import 'package:weather/costum_text_field.dart';
import 'package:weather/home_screen.dart';
import 'package:weather/login_screen.dart';
import 'package:weather/main_screen.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final _fromkey = GlobalKey<FormState>();
  final AuthService service = AuthService();
  bool isloading = false;

  void handleform() async {
    setState(() {
      isloading = true;
    });
    if (_fromkey.currentState!.validate()) {
      String result = await service.signup(
        username: usernameController.text,
        email: emailController.text,
        password: passwordController.text,
        phone: phoneController.text,
      );
      if (result == 'success') {
        Get.snackbar('sucess', 'Signup Sucessful');
        debugPrint('Signup Sucessful');
        Get.to(() => HomeScreen());
        setState(() {
          isloading = false;
        });
      } else {
        Get.snackbar('error', ' signup Failed');
        debugPrint('Signup Failed');
        setState(() {
          isloading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Signup screen')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _fromkey,
          child: Column(
            children: [
              CustomTextFiled(
                hintText: 'Username',
                prefixIcon: Icons.person,
                controller: usernameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'usernmae is required ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              CustomTextFiled(
                hintText: 'Email',
                prefixIcon: Icons.email,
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
              const SizedBox(height: 12),
              CustomTextFiled(
                hintText: 'Phone',
                prefixIcon: Icons.phone,
                controller: phoneController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'phone number  is required ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isloading ? null : handleform,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: isloading
                      ? SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.green,
                      strokeWidth: 2,
                    ),
                  )
                      : Text('Signup'),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(' have already account?'),
                  TextButton(
                    onPressed: () => Get.to(() => Login()),
                    child: Text('login'),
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
