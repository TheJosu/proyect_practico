import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/login_screen.dart';
import 'services/auth_service.dart';

void main() async {
  // --- Parte 1: Configuración del entorno ---
  WidgetsFlutterBinding.ensureInitialized();
  
  // --- Parte 3: Inicializar Firebase ---
  await Firebase.initializeApp(); 
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Firebase Auth',
      theme: ThemeData(primarySwatch: Colors.blue),
      // --- Parte 8: Persistencia de Sesiones ---
      // Usamos un StreamBuilder para escuchar el estado de la autenticación.
      // Si el usuario ya está logueado (sesión activa), Firebase lo recuerda
      // y mostramos la pantalla principal (Home). Si no, mostramos Login.
      home: StreamBuilder(
        stream: AuthService().authStateChanges,
        builder: (context, snapshot) {
          // Si la conexión está esperando, muestra carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          // Si hay datos en el snapshot, el usuario tiene sesión activa
          if (snapshot.hasData) {
            return const HomeScreen(); // Usuario autenticado
          }
          
          // Si no hay datos, el usuario debe iniciar sesión
          return const LoginScreen();
        },
      ),
    );
  }
}

// Pantalla simple para cuando el usuario está logueado
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bienvenido"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            // Llamamos al método de cerrar sesión del servicio
            onPressed: () => AuthService().signOut(),
          )
        ],
      ),
      body: const Center(
        child: Text("Lo lograron chicos, están logueados!"),
      ),
    );
  }
}