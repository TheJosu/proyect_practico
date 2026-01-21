import 'package:firebase_auth/firebase_auth.dart';

// --- Parte 9: Optimización del Código ---
// Aplicamos principios de OOP creando una clase dedicada (Singleton o Servicio)
// para manejar exclusivamente la lógica de autenticación, mejorando la legibilidad.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Stream para detectar cambios en la sesión (Login/Logout) en tiempo real
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // --- Parte 6: Implementar la Funcionalidad de Registro ---
  Future<String?> registerUser({required String email, required String password}) async {
    // --- Parte 10: Manejo de Errores ---
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null; // Null significa éxito
    } on FirebaseAuthException catch (e) {
      // Retornamos el mensaje de error para mostrarlo en la UI
      return e.message;
    } catch (e) {
      return "Ocurrió un error desconocido";
    }
  }

  // --- Parte 7: Implementar la Funcionalidad de Inicio de Sesión ---
  Future<String?> loginUser({required String email, required String password}) async {
    // --- Parte 10: Manejo de Errores ---
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null; // Éxito
    } on FirebaseAuthException catch (e) {
      return e.message; // Error específico de Firebase
    } catch (e) {
      return "Error al iniciar sesión";
    }
  }

  // Método para cerrar sesión
  Future<void> signOut() async {
    await _auth.signOut();
  }
}