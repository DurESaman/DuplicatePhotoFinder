
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<UserCredential> signup(
      String name,
      String email,
      String password,
      ) async {
    UserCredential result =
    await auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    await result.user?.updateDisplayName(name.trim());

    return result;
  }

  Future<UserCredential> login(
      String email,
      String password,
      ) async {
    return await auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> logout() async {
    await auth.signOut();
  }

  Future<void> forgotPassword(String email) async {
    await auth.sendPasswordResetEmail(
      email: email.trim(),
    );
  }
}
