import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // 1. Méthode login()
  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null; // succès, pas d'erreur
    } on FirebaseAuthException catch (e) {
      return _handleError(e.code);
    } catch (e) {
      return 'Une erreur inattendue est survenue.';
    }
  }

  // 2. Méthode _handleError() avec au moins 3 codes d'erreur Firebase
  String _handleError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'Aucun utilisateur trouvé avec cet email.';
      case 'wrong-password':
        return 'Mot de passe incorrect.';
      case 'invalid-email':
        return 'L\'adresse email est invalide.';
      case 'user-disabled':
        return 'Ce compte a été désactivé.';
      case 'too-many-requests':
        return 'Trop de tentatives. Veuillez réessayer plus tard.';
      case 'network-request-failed':
        return 'Erreur réseau. Vérifiez votre connexion internet.';
      default:
        return 'Erreur de connexion : $code';
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
