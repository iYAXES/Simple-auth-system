import 'package:firebase_auth/firebase_auth.dart';
import 'package:users_authen/models/user_model.dart';

class AuthService {
  static final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  //Set up Sign Up Page
  static Future<UserModel?> signUp(String email, String password) async {
    try {
      //
      UserCredential credential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      if (credential.user != null) {
        return UserModel(
          uid: credential.user!.uid,
          email: credential.user!.email!,
        );
      }
      return null;
      //
    } catch (e) {
      return null;
    }
  }

  //Set Up SignOut User
  static Future<void> signOut() {
    return _firebaseAuth.signOut();
  }

  //Set up Login User
  static Future<UserModel?> signIn(String email, String password) async {
    try {
      //
      UserCredential credential = await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);

      if (credential.user != null) {
        return UserModel(
          uid: credential.user!.uid,
          email: credential.user!.email!,
        );
      }
      return null;
      //
    } catch (e) {
      return null;
    }
  }
}
