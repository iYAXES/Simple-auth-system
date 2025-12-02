import 'package:flutter/material.dart';
import 'package:users_authen/services/auth_service.dart';
import 'package:users_authen/shared/styled_button.dart';
import 'package:users_authen/shared/styled_text.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _errorFeedback;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: StyledBodyText('sign up for a new account')),
          SizedBox(height: 16),
          Form(
            key: _formKey,
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    label: Text('email'),
                    prefixIcon: Icon(Icons.email),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter a email address';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    label: Text('password'),
                    prefixIcon: Icon(Icons.lock),
                  ),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter a password';
                    }
                    if (value.length < 8) {
                      return 'Password less than 8 characters';
                    }
                    return null;
                  },
                ),

                //Output eRROR Feedback
                if (_errorFeedback != null)
                  Text(_errorFeedback!, style: TextStyle(color: Colors.red)),
                SizedBox(height: 16),
                StyledButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        _errorFeedback = null;
                      });
                      final email = _emailController.text.trim();
                      final password = _passwordController.text.trim();
                      //
                      final user = await AuthService.signUp(email, password);

                      //eRROR Feedback
                      if (user == null) {
                        setState(() {
                          _errorFeedback = 'unable to sign up user';
                        });
                      }
                    }
                  },
                  child: StyledButtonText('sign up'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
