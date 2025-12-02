import 'package:flutter/material.dart';
import 'package:users_authen/services/auth_service.dart';
import 'package:users_authen/shared/styled_button.dart';
import 'package:users_authen/shared/styled_text.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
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
          Center(child: StyledBodyText('already have an account?')),
          SizedBox(height: 16),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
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
                    return null;
                  },
                ),

                //Output eRROR Message here
                if (_errorFeedback != null)
                  Text(_errorFeedback!, style: TextStyle(color: Colors.red)),
                SizedBox(height: 16),
                StyledButton(
                  onPressed: () async {
                    setState(() {
                      _errorFeedback = null;
                    });
                    //
                    if (_formKey.currentState!.validate()) {
                      final email = _emailController.text.trim();
                      final password = _passwordController.text.trim();

                      final user = await AuthService.signIn(email, password);

                      //eRROR Feedback
                      if (user == null) {
                        setState(() {
                          _errorFeedback = 'incorrect login credentials';
                        });
                      }
                    }
                  },
                  child: StyledButtonText('sign in'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
