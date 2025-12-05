import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatelessWidget {
  final TextEditingController loginController = TextEditingController();

  void _validateReset(BuildContext context) {
    if (loginController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Будь ласка, введіть логін або email")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Пароль скинуто (демо)")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Відновлення паролю")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: loginController,
              decoration: InputDecoration(labelText: "Логін або email"),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _validateReset(context),
              child: Text("Скинути пароль"),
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
