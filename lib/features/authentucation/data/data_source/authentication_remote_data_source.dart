import 'package:cloud_firestore/cloud_firestore.dart'; // 🔥 Add this
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:registration_system/core/failure.dart';
import 'package:registration_system/features/authentucation/data/model/user_model.dart';
import 'package:registration_system/features/authentucation/domain/entities/user.dart';
import 'package:dartz/dartz.dart';

abstract class AuthenticationRemoteDataSource {
  Future<Either<Failure, User>> login(String email, String password, String role);
  Future<Either<Failure, User>> register(String email, String password, String name, String role);
  Future<Either<Failure, void>> logout();
}

class AuthenticationRemoteDataSourceImpl implements AuthenticationRemoteDataSource {
  final fb.FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore; // 🔥 Add Firestore

  AuthenticationRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore, // 🔥
  });

  @override
Future<Either<Failure, User>> login(String email, String password, String role) async {
  try {
    final credential = await firebaseAuth.signInWithEmailAndPassword(
        email: email, password: password);
    final fb.User? firebaseUser = credential.user;

    if (firebaseUser != null) {
      // 🔥 Fetch user document from Firestore
      final userDoc =
          await firestore.collection('users').doc(firebaseUser.uid).get();

      if (!userDoc.exists) {
        await firebaseAuth.signOut(); // extra safety
        return Left(Failure(message: "User data not found in Firestore."));
      }

      final userData = userDoc.data()!;
      final userRole = userData['role'];

      // 🔥 Check if selected role matches stored role
      // Here, you should pass in the expected role from UI when logging in
      if (userRole != role) {
        await firebaseAuth.signOut(); // prevent session
        return Left(Failure(message: "Incorrect role selected. Please login as $userRole."));
      }

      // ✅ Role matches, return user
      final user = UserModel(
        name: userData['name'],
        email: userData['email'],
        role: userData['role'],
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
  Future<Either<Failure, User>> register(String email, String password, String name, String role) async {
    try {
      // 🔥 1. Create user in Firebase Auth
      final credential = await firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
      final fb.User? firebaseUser = credential.user;

      if (firebaseUser != null) {
        await firebaseUser.updateDisplayName(name);

        // 🔥 2. Save user data in Firestore
        await firestore.collection('users').doc(firebaseUser.uid).set({
          "uid": firebaseUser.uid,
          "name": name,
          "email": email,
          "role": role,
          "createdAt": FieldValue.serverTimestamp(),
        });

        // 🔥 3. Map to domain model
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
