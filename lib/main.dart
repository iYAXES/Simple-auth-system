import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:users_authen/models/user_model.dart';
import 'package:users_authen/providers/auth_providers.dart';
import 'package:users_authen/screens/profile/profile.dart';
import 'package:users_authen/screens/welcome/welcome.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<UserModel?> user = ref.watch(authProvider); 
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: user.when(
        data: (value) {
          if (value == null) {
            return WelcomeScreen();
          }
          return ProfileScreen(user: value);
        },
        error: (error, stackTrace) => Text('Unable to load App'),
        loading: () => Center(child: CircularProgressIndicator()),
      ),
       
    );
  }
}
