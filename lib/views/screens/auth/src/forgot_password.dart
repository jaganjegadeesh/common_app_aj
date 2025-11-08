// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import '/views/views.dart';
import '/services/services.dart';
import '/theme/theme.dart';
import '/utils/utils.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();

  Future<bool> _verifyEmail() async {
    var result = await AuthService.checkUserEmailExists(email: _email.text);
    return result;
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      futureLoading(context);
      _verifyEmail().then((value) async {
        if (value) {
          try {
            await AuthService.sendPasswordResetEmail(_email.text);
            Navigator.pop(context);
            _email.clear();
            Snackbar.showSnackBar(
              context,
              content: "Password reset email sent. Please check your inbox.",
              isSuccess: true,
            );
          } catch (e, st) {
            debugPrint("${e.toString()}, ${st.toString()}");
            Snackbar.showSnackBar(
              context,
              content: e.toString(),
              isSuccess: false,
            );
          }
        } else {
          Navigator.pop(context);
          Snackbar.showSnackBar(
            context,
            content: "Email not found. Please try again",
            isSuccess: false,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              children: [
                _appbar(context),
                const Divider(),
                Text(
                  "Forgot Password?",
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  "No worries! We’ll help you reset your password.",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  "Enter your email to receive a password reset link.",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 10),
                Form(
                  key: _formKey,
                  child: FormFields(
                    controller: _email,
                    valid: (value) =>
                        Validation.validEmail(input: value ?? '', isReq: true),
                    keyboardType: TextInputType.emailAddress,
                    hintText: "example@domain.com",
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                    shadowColor: Colors.black.withValues(alpha: 0.3),
                  ),
                  child: const Text(
                    "Get Link",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Row _appbar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.shade200,
            ),
            child: const Icon(Icons.arrow_back_ios_new_rounded),
          ),
          onPressed: () async {
            var result = await showDialog(
              context: context,
              builder: (context) {
                return const AlertBox(
                  title: "Exit",
                  content: "Are you sure want to exit?",
                  successText: "Yes",
                  cancelText: "No",
                );
              },
            );
            if (result != null) {
              if (result) {
                Navigator.pop(context);
              }
            }
          },
        ),
        Image.asset(ImageAssets.logoTransparent, height: 50, width: 50),
      ],
    );
  }
}
