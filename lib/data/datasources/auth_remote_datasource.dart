import 'package:google_sign_in/google_sign_in.dart';
import '../../core/error/exceptions.dart';
import '../models/auth_user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthUserModel> signInWithGoogle();
  Future<void> signOut();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final GoogleSignIn googleSignIn;

  AuthRemoteDataSourceImpl(this.googleSignIn);

  @override
  Future<AuthUserModel> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? account = await googleSignIn.signIn();
      if (account == null) {
        throw const ServerException('Google Sign-In was cancelled');
      }

      return AuthUserModel(
        id: account.id,
        name: account.displayName ?? '',
        email: account.email,
        avatarUrl: account.photoUrl ?? '',
      );
    } catch (e) {
      throw ServerException('Google Sign-In failed: ${e.toString()}');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await googleSignIn.signOut();
    } catch (e) {
      throw ServerException('Sign out failed: ${e.toString()}');
    }
  }
}