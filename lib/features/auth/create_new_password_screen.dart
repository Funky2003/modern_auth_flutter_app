import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:modern_auth_app_design/features/auth/new_password_success_screen.dart';

import '../../core/app_colors.dart';
import '../../shared/app_back_button.dart';
import 'login_screen.dart';

class CreateNewPasswordScreen extends StatefulWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  State<CreateNewPasswordScreen> createState() => _CreateNewPasswordScreenState();
}

class _CreateNewPasswordScreenState extends State<CreateNewPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _passwordTextEditingController = .new();
  final TextEditingController _cPasswordTextEditingController = .new();

  final FocusNode _passwordFocusNode = .new();
  final FocusNode _cPasswordFocusNode = .new();

  late TapGestureRecognizer _tapGestureRecognizer;

  void _disposeResources() {
    _passwordTextEditingController.dispose();
    _cPasswordTextEditingController.dispose();

    _passwordFocusNode.dispose();
    _cPasswordFocusNode.dispose();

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
                  "Create New Password",
                  style: TextStyle(
                      fontWeight: .bold,
                      fontSize: 30,
                      color: AppColors.primaryDarkColor
                  ),
                ),
                Text(
                  "Your new password must be unique from those previously used.",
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
                            hintText: "New Password",
                            controller: _passwordTextEditingController,
                            focusNode: _passwordFocusNode,
                            nextFocusNode: _cPasswordFocusNode
                        ),
                        const SizedBox(height: 16),

                        _buildInputFilled(
                            hintText: "Confirm Password",
                            controller: _cPasswordTextEditingController,
                            focusNode: _cPasswordFocusNode
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),

                SizedBox(
                  width: .infinity,
                  child: FilledButton(
                      onPressed: () {
                        ///Todo: Reset password
                        if (_formKey.currentState!.validate()) {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (builder) => const NewPasswordSuccessScreen()),
                          );
                        }
                      },
                      style: FilledButton.styleFrom(
                          padding: const .symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: .circular(8)
                          ),
                          backgroundColor: AppColors.primaryDarkColor
                      ),
                      child: Text(
                        "Reset Password",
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
      keyboardType: .visiblePassword,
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
      validator: (val) {
        if (_passwordTextEditingController.text.isEmpty) return "Password cannot be empty!";
        if (_cPasswordTextEditingController.text.isEmpty) return "Confirm Password cannot be empty!";

        if (_passwordTextEditingController.text != _cPasswordTextEditingController.text) return "Passwords Do Not Match!";

        return null;
      },
    );
  }
}

