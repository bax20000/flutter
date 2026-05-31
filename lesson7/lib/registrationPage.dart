import 'package:flutter/material.dart';
import 'package:lesson7/resultPage.dart';

class RegistrationPage extends StatefulWidget {
  @override
  State<RegistrationPage> createState() => RegistrationPageState();
}

class RegistrationPageState extends State<RegistrationPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final surnameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final loginController = TextEditingController();
  final passwordController = TextEditingController();
  final repeatPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    surnameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    loginController.dispose();
    passwordController.dispose();
    repeatPasswordController.dispose();
    super.dispose();
  }

  void submitForm() {
    if (formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Успех')));
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultPage(
            name: nameController.text,
            surname: surnameController.text,
            phone: phoneController.text,
            email: emailController.text,
            login: loginController.text,
            password: passwordController.text,
            repeatPassword: repeatPasswordController.text,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('registration')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              buildTextField(
                controller: nameController,
                label: 'name',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Type name';
                  }
                  if (!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)) {
                    return 'Only letters';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24),

              buildTextField(
                controller: surnameController,
                label: 'surname',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Type surname';
                  }
                  if (!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)) {
                    return 'Only letters';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24),

              buildTextField(
                controller: phoneController,
                label: 'phone',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Type phone';
                  }
                  if (!RegExp(r'^[0-9+]+$').hasMatch(value)) {
                    return 'Only numbers';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24),

              buildTextField(
                controller: emailController,
                label: 'email',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Type email';
                  }
                  ;
                  if (!value.contains('@')) {
                    return 'Invalid email';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24),

              buildTextField(
                controller: loginController,
                label: 'login',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Type login';
                  }
                  if (!RegExp(r'^[a-zA-Zа-яА-Я]+$').hasMatch(value)) {
                    return 'Only letters';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24),

              buildTextField(
                controller: passwordController,
                label: 'password',
                obsureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Type password';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24),

              buildTextField(
                controller: repeatPasswordController,
                label: 'repeat password',
                obsureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Repeat password';
                  }
                  if (value != passwordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: submitForm,
                  child: Text('Registration'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    bool obsureText = false,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        obscureText: obsureText,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(),
        ),
        validator: validator,
      ),
    );
  }
}
