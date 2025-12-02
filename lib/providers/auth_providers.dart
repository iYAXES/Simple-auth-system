//
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:users_authen/models/user_model.dart';

final authProvider = StreamProvider.autoDispose<UserModel?>((ref) async* {
  //create user stream to check when there's user and when it is null

  //
  final Stream<UserModel?> userStream = FirebaseAuth.instance
      .authStateChanges()
      .map((user) {
        if (user != null) {
          return UserModel(uid: user.uid, email: user.email!);
        }
        return null;
      });

  //return a YIELD to change between available user and not available user
  //
  await for (final user in userStream) {
    yield user;
  }
});
