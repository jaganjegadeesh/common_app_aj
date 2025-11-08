// ignore_for_file: use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '/theme/theme.dart';
import '/models/models.dart';
import '/services/services.dart';
import '/utils/utils.dart';
import '/views/views.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool _passwordVisible = false;
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<void> _submitForm() async {
    // if (_formKey.currentState!.validate()) {
      try {
        futureLoading(context);

        User? user;
        if (!kIsWeb && kIsMobile) {
          user = await AuthService.signInWithEmailAndPassword(
            _email.text.trim(),
            _password.text.trim(),
          );
        }

        if (user != null || kIsWeb || kIsDesktop) {
          var result = await AuthService.checkLogin(
            email: _email.text.trim(),
            password: _password.text.trim(),
          );

          Navigator.pop(context);

          if (result["status"]) {
            Snackbar.showSnackBar(
              context,
              isSuccess: true,
              content: "Login Successfully",
            );
            EmployeeModel userModel = EmployeeModel.fromMap(
              result["uid"],
              result["userData"],
            );
            Spdb.setLogin(model: userModel, cid: result["collectionId"]);
            // await CacheService.syncAllCollections();
            Navigate.routeReplace(context, const MainScreen());
          } else {
            Snackbar.showSnackBar(
              context,
              isSuccess: false,
              content: result['error'],
            );
            if (!kIsWeb && kIsMobile) {
              AuthService.signOut();
            }
          }
        }
      } catch (e, st) {
        debugPrint("${e.toString()}, ${st.toString()}");
        Navigator.pop(context);
        Snackbar.showSnackBar(context, content: e.toString(), isSuccess: false);
      }
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 450),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 36,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueGrey.withValues(alpha: 0.08),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Image.asset(
                          ImageAssets.logoTransparent,
                          height: 55,
                          width: 55,
                        ),
                      ),
                      const Divider(height: 30, thickness: 1.2),
                      const SizedBox(height: 10),
                      Text(
                        "Login",
                        style: Theme.of(context).textTheme.headlineMedium!
                            .copyWith(
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF1C1F23),
                            ),
                      ),
                      Row(
                        children: [
                          Text(
                            "Don't have account?",
                            style: Theme.of(context).textTheme.bodyLarge!
                                .copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey[700],
                                ),
                          ),
                          TextButton(
                            child: Text(
                              "Register",
                              style: Theme.of(context).textTheme.bodyLarge!
                                  .copyWith(
                                    color: const Color(0xFF1565C0),
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            onPressed: () {},
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Email",
                            style: Theme.of(context).textTheme.bodyLarge!
                                .copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey[700],
                                ),
                          ),
                          const SizedBox(height: 8),
                          FormFields(
                            controller: _email,
                            valid: (value) => Validation.validEmail(
                              input: value ?? '',
                              isReq: true,
                            ),
                            keyboardType: TextInputType.emailAddress,
                            hintText: "example@domain.com",
                            prefixIcon: const Icon(Iconsax.sms, size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Password",
                            style: Theme.of(context).textTheme.bodyLarge!
                                .copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey[700],
                                ),
                          ),
                          const SizedBox(height: 8),
                          FormFields(
                            valid: (value) => Validation.commonValidation(
                              input: value ?? '',
                              isReq: true,
                              label: "Password",
                            ),
                            controller: _password,
                            keyboardType: TextInputType.visiblePassword,
                            hintText: "••••••••",
                            obsecureText: !_passwordVisible,
                            prefixIcon: const Icon(Iconsax.lock, size: 20),
                            suffixIcon: IconButton(
                              onPressed: () => setState(() {
                                _passwordVisible = !_passwordVisible;
                              }),
                              icon: Icon(
                                _passwordVisible
                                    ? Iconsax.eye
                                    : Iconsax.eye_slash,
                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => Navigate.route(
                                context,
                                const ForgotPassword(),
                              ),
                              child: Text(
                                "Forgot Password?",
                                style: Theme.of(context).textTheme.bodyLarge!
                                    .copyWith(
                                      color: const Color(0xFF1565C0),
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        height: 55,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF0052D4),
                                Color(0xFF4364F7),
                                Color(0xFF6FB1FC),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                  0xFF0056D2,
                                ).withValues(alpha: 0.3),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: _submitForm,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.transparent,
                              shadowColor: AppColors.transparent,
                              foregroundColor: AppColors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.1,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
