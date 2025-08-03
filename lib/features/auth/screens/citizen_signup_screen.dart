// FILE: auth/screens/citizen_signup_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hopebridge/features/auth/widgets/auth_form_field.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/loading_overlay.dart';
//import '../../../shared/widgets/auth_form_field.dart';
import '../../../constants/app_colors.dart';
import '../../../providers/auth_provider.dart';

class CitizenSignupScreen extends ConsumerStatefulWidget {
  const CitizenSignupScreen({super.key});

  @override
  ConsumerState<CitizenSignupScreen> createState() =>
      _CitizenSignupScreenState();
}

class _CitizenSignupScreenState extends ConsumerState<CitizenSignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final authNotifier = ref.read(authProvider.notifier);

    return LoadingOverlay(
      isLoading: authState.isLoading,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryDark,
                  ),
                ),
                const SizedBox(height: 16),
                AuthFormField(
                  controller: _nameController,
                  label: "Full Name",
                  keyboardType: TextInputType.name,
                  hintText: '',
                  validator: (value) {},
                ),
                const SizedBox(height: 16),
                AuthFormField(
                  controller: _emailController,
                  label: "Email",
                  keyboardType: TextInputType.emailAddress,
                  hintText: '',
                  validator: (value) {},
                ),
                const SizedBox(height: 16),
                AuthFormField(
                  controller: _passwordController,
                  label: "Password",
                  obscureText: true,
                  hintText: '',
                ),
                const SizedBox(height: 32),
                CustomButton(
                  text: "Sign Up",
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      await authNotifier.signUp(
                        name: _nameController.text.trim(),
                        email: _emailController.text.trim(),
                        password: _passwordController.text.trim(),
                        role: 'citizen',
                      );
                    }
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account?"),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Log In"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
