import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controladores de texto
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  // Instancia de nuestro servicio optimizado (Parte 9)
  final AuthService _authService = AuthService();
  
  bool isRegistering = false; // Para alternar entre Login y Registro

  void _submitForm() async {
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();
    String? errorMessage;

    if (isRegistering) {
      // --- Parte 6: Llamada a lógica de Registro ---
      errorMessage = await _authService.registerUser(email: email, password: password);
    } else {
      // --- Parte 7: Llamada a lógica de Inicio de Sesión ---
      errorMessage = await _authService.loginUser(email: email, password: password);
    }

    // --- Parte 10: Manejo de Errores (Retroalimentación al usuario) ---
    if (errorMessage != null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: Colors.red,
        ),
      );
    }
    // Si no hay error, el Stream en main.dart manejará la redirección automáticamente (Parte 8)
  }

  @override
  Widget build(BuildContext context) {
    // --- Parte 5: Diseñar la Interfaz de Usuario ---
    return Scaffold(
      appBar: AppBar(title: Text(isRegistering ? "Registro" : "Inicio de Sesión")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Widgets de UI aprendidos en Flutter
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: "Correo Electrónico"),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: "Contraseña"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitForm,
              child: Text(isRegistering ? "Registrarse" : "Ingresar"),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  isRegistering = !isRegistering;
                });
              },
              child: Text(isRegistering 
                  ? "¿Tienes cuenta? Inicia sesión" 
                  : "¿No tienes cuenta? Regístrate"),
            )
          ],
        ),
      ),
    );
  }
}