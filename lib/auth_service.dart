import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Future<void> signUp({required String name , required  String email , required String Password }) async{
    final cred = await _auth.createUserWithEmailAndPassword(email: email, password: Password);
    await cred.user!.updateDisplayName(name);
  }


  Future<void> signIn({required String email , required String Password}) async{
    await _auth.signInWithEmailAndPassword(email: email, password: Password);
  }

Future <void> resetPassword({required String email}) async{
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> signOut() async{
    await _auth.signOut();
  }

  static String message(FirebaseAuthException e){
    switch(e.code){
      case "invalid-email":
        return "Email is not valid or badly formatted.";
      case "email-already-in-use":
        return "Email is already in use on different account.";
      case "weak-password":
        return "Password is not strong enough.";
      case "invalid-credential":
        return "The credential is invalid.";
      case "user-not-found":
        return "Email is not found, please create an account.";
      case "wrong-password":
        return "Incorrect password, please try again.";
      case "too-many-requests":
        return "Too many requests, please try again later.";
      case "network-request-failed":
        return "No internet connection.";
      case "operation-not-allowed":
        return "This operation is not allowed.";
      default:
        return "An undefined Error happened.";
    }
  }
}