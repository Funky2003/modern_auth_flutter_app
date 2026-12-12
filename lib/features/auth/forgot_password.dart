import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:modern_auth_app_design/features/auth/login_screen.dart';
import 'package:modern_auth_app_design/features/auth/otp_verification_screen.dart';

import '../../core/app_colors.dart';
import '../../shared/app_back_button.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailTextEditingController = TextEditingController();

  final FocusNode _emailFocusNode = FocusNode();

  late TapGestureRecognizer _tapGestureRecognizer;

  void _disposeResources() {
    _emailTextEditingController.dispose();

    _emailFocusNode.dispose();

    _tapGestureRecognizer.dispose();
  }

  @override
  void initState() {
    _tapGestureRecognizer = TapGestureRecognizer()..onTap = () {
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (builder) => const LoginScreen())
      );
    };
    super.initState();
  }

  @override
  void dispose() {
    _disposeResources();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const .symmetric(horizontal: 22.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                AppBackButton(),
                const SizedBox(height: 28),

                Text(
                  "Forgot Password?",
                  style: TextStyle(
                      fontWeight: .bold,
                      fontSize: 30,
                      color: AppColors.primaryDarkColor
                  ),
                ),
                Text(
                  "Don't worry! It occurs. Please enter the email address linked with your account.",
                  style: TextStyle(
                      fontWeight: .w500,
                      fontSize: 16,
                      color: AppColors.primaryGreyColor
                  ),
                ),

                Padding(
                  padding: const .symmetric(vertical: 32),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        _buildInputFilled(
                            hintText: "Enter your email",
                            controller: _emailTextEditingController,
                            focusNode: _emailFocusNode
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(
                  width: .infinity,
                  child: FilledButton(
                      onPressed: () {
                        ///Todo: Navigate to OTP screen
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (builder) => const OtpVerificationScreen())
                        );
                      },
                      style: FilledButton.styleFrom(
                          padding: const .symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: .circular(8)
                          ),
                          backgroundColor: AppColors.primaryDarkColor
                      ),
                      child: Text(
                        "Send Code",
                        style: TextStyle(
                            fontWeight: .w600
                        ),
                      )
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: Text.rich(
          TextSpan(
              children: [
                TextSpan(
                    text: "Remember password? "
                ),
                TextSpan(
                    recognizer: _tapGestureRecognizer,
                    text: "Login",
                    style: TextStyle(
                        color: AppColors.primaryGreenColor,
                        fontWeight: .bold
                    )
                )
              ]
          )
      ),
      floatingActionButtonLocation: .centerDocked,
    );
  }

  Widget _buildInputFilled({
    required String hintText,
    required TextEditingController controller,
    required FocusNode focusNode,
    FocusNode? nextFocusNode,
  }) {
    return TextFormField(
      focusNode: focusNode,
      controller: controller,
      onFieldSubmitted: (_) {
        if (nextFocusNode != null) {
          FocusScope.of(context).requestFocus(nextFocusNode);
        } else {
          FocusScope.of(context).unfocus();
        }
      },
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      decoration: InputDecoration(
          border: OutlineInputBorder(
              borderSide: BorderSide(
                  color: AppColors.primaryBorderColor,
                  width: 1
              ),
              borderRadius: .circular(8)
          ),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: AppColors.primaryBorderColor,
                  width: 1
              ),
              borderRadius: .circular(8)
          ),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: AppColors.primaryDarkColor,
                  width: 1
              ),
              borderRadius: .circular(8)
          ),
          filled: true,
          fillColor: AppColors.primaryTextFilledColor,
          hintText: hintText,
          hintStyle: TextStyle(
              color: AppColors.primaryGreyColor
          )
      ),
    );
  }
}

