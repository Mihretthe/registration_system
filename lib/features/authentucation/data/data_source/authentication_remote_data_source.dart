import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/authentucation/data/model/user_model.dart';
import 'package:registration_system/features/authentucation/domain/entities/user.dart';
import 'package:dartz/dartz.dart';

abstract class AuthenticationRemoteDataSource {
  Future<Either<Failure, User>> login(String email, String password);
  Future<Either<Failure, User>> register(String email, String password, String name, bool role);
  Future<Either<Failure, void>> logout();
}

class AuthenticationRemoteDataSourceImpl implements AuthenticationRemoteDataSource {
  final fb.FirebaseAuth firebaseAuth;

  AuthenticationRemoteDataSourceImpl({required this.firebaseAuth});

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final credential = await firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
      final fb.User? firebaseUser = credential.user;

      if (firebaseUser != null) {
        // Map Firebase user to your domain User entity
        final user = UserModel(
          name: firebaseUser.displayName ?? '',
          email: firebaseUser.email ?? '',
          role: false, // default role, adjust if you store roles elsewhere
        );
        return Right(user);
      } else {
        return Left(Failure(message: "Login failed: No user found."));
      }
    } on fb.FirebaseAuthException catch (e) {
      return Left(Failure(message: e.message ?? "Login failed"));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> register(String email, String password, String name, bool role) async {
    try {
      final credential = await firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
      final fb.User? firebaseUser = credential.user;

      if (firebaseUser != null) {
        // Optionally, set the display name
        await firebaseUser.updateDisplayName(name);

        final user = UserModel(
          name: name,
          email: email,
          role: role,
        );

        return Right(user);
      } else {
        return Left(Failure(message: "Registration failed: No user created."));
      }
    } on fb.FirebaseAuthException catch (e) {
      return Left(Failure(message: e.message ?? "Registration failed"));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await firebaseAuth.signOut();
      return const Right(null);
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
