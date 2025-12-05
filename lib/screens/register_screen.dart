import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController loginController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void _validateRegister(BuildContext context) {
    if (nameController.text.isEmpty ||
        loginController.text.isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Будь ласка, заповніть всі поля")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Успішна реєстрація (демо)")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Реєстрація")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Ім’я користувача"),
            ),
            SizedBox(height: 16),
            TextField(
              controller: loginController,
              decoration: InputDecoration(labelText: "Логін"),
            ),
            SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Пароль"),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _validateRegister(context),
              child: Text("Зареєструватися"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Повернутися на логін"),
            ),
          ],
        ),
      ),
    );
  }
}
