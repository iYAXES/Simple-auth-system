import 'package:flutter/material.dart';
import 'package:users_authen/models/user_model.dart';
import 'package:users_authen/services/auth_service.dart';
import 'package:users_authen/shared/styled_button.dart';
import 'package:users_authen/shared/styled_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.user});

final UserModel user;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const StyledAppBarText('Your Profile'),
        backgroundColor: Colors.blue[500],
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            StyledHeading('Profile'),
            
            StyledBodyText('Welcome, ${user.email}'),
            SizedBox(height: 16),
            StyledButton(
              onPressed: () {
                AuthService.signOut();
              },
              child: StyledButtonText('Log out'),
            ),
          ],
        ),
      ),
    );
  }
}
