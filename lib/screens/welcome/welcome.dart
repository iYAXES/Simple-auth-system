import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:users_authen/screens/welcome/signin_screen.dart';
import 'package:users_authen/screens/welcome/signup_screen.dart';

import 'package:users_authen/shared/styled_text.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool isSignUp = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const StyledAppBarText('Flutter Auth'),
        backgroundColor: Colors.blue[500],
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              StyledHeading('Welcome.'),
              //
              if (isSignUp)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SignupScreen(),
                    StyledBodyText('Already have an account?'),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          isSignUp = false;
                        });
                      },
                      child: Text(
                        'sign in instead',
                        style: GoogleFonts.poppins(),
                      ),
                    ),
                  ],
                ),
              // Sign in User
              if (!isSignUp)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SigninScreen(),
                    StyledBodyText('need an account?'),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          isSignUp = true;
                        });
                      },
                      child: Text('create here', style: GoogleFonts.poppins()),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
