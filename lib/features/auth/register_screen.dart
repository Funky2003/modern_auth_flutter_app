import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:modern_auth_app_design/features/auth/login_screen.dart';

import '../../core/app_assets.dart';
import '../../core/app_colors.dart';
import '../../shared/app_back_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _usernameTextEditingController = TextEditingController();
  final TextEditingController _emailTextEditingController = TextEditingController();
  final TextEditingController _cPasswordTextEditingController = TextEditingController();
  final TextEditingController _passwordTextEditingController = TextEditingController();

  final FocusNode _usernameFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  final FocusNode _cPasswordFocusNode = FocusNode();

  late TapGestureRecognizer _tapGestureRecognizer;

  bool _showPassword = true;

  void _disposeResources() {
    _usernameTextEditingController.dispose();
    _emailTextEditingController.dispose();
    _passwordTextEditingController.dispose();
    _cPasswordTextEditingController.dispose();

    _usernameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _cPasswordFocusNode.dispose();

    _tapGestureRecognizer.dispose();
  }

  final List<String> _socialIcons = [
    AppAssets.facebookIcon,
    AppAssets.googleIcon,
    AppAssets.appleIcon
  ];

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
                  "Hello! Register to get\nstarted",
                  style: TextStyle(
                      fontWeight: .bold,
                      fontSize: 30,
                      color: AppColors.primaryDarkColor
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
                            hintText: "Username",
                            controller: _usernameTextEditingController,
                            focusNode: _usernameFocusNode,
                            nextFocusNode: _emailFocusNode
                        ),
                        const SizedBox(height: 16),

                        _buildInputFilled(
                            hintText: "Email",
                            controller: _emailTextEditingController,
                            focusNode: _emailFocusNode,
                            nextFocusNode: _passwordFocusNode
                        ),
                        const SizedBox(height: 16),

                        _buildInputFilled(
                            hintText: "Password",
                            controller: _passwordTextEditingController,
                            focusNode: _passwordFocusNode,
                            nextFocusNode: _cPasswordFocusNode
                        ),
                        const SizedBox(height: 16),

                        _buildInputFilled(
                            hintText: "Confirm password",
                            controller: _cPasswordTextEditingController,
                            focusNode: _cPasswordFocusNode
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(
                  width: .infinity,
                  child: FilledButton(
                      onPressed: () {
                        ///Todo: Register an account
                      },
                      style: FilledButton.styleFrom(
                          padding: const .symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: .circular(8)
                          ),
                          backgroundColor: AppColors.primaryDarkColor
                      ),
                      child: Text(
                        "Register",
                        style: TextStyle(
                            fontWeight: .w600
                        ),
                      )
                  ),
                ),
                const SizedBox(height: 36),

                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Expanded(
                      child: Container(
                        height: 1,
                        color: AppColors.primaryBorderColor,
                      ),
                    ),

                    Padding(
                      padding: const .symmetric(horizontal: 12.0),
                      child: Text(
                        "Or Register with",
                        style: TextStyle(
                            fontWeight: .w600,
                            color: AppColors.primaryDarkGreyColor
                        ),
                      ),
                    ),

                    Expanded(
                      child: Container(
                        height: 1,
                        color: AppColors.primaryBorderColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),

                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: List.generate(_socialIcons.length, (index) {

                    final String iconRef = _socialIcons[index];

                    bool isMiddleButton = index == 1;

                    return Expanded(
                      child: Padding(
                        padding: .symmetric(horizontal: isMiddleButton ? 8.0 : 0),
                        child: IconButton(
                            onPressed: () {
                              ///Todo: Register with this social
                            },
                            style: IconButton.styleFrom(
                                padding: const .symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                    borderRadius: .circular(8)
                                ),
                                side: BorderSide(
                                    color: AppColors.primaryBorderColor,
                                    width: 1
                                )
                            ),
                            icon: Image(
                              image: AssetImage(iconRef),
                              height: 26,
                            )
                        ),
                      ),
                    );
                  }),
                )
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: Text.rich(
          TextSpan(
              children: [
                TextSpan(
                    text: "Already have an account? "
                ),
                TextSpan(
                    recognizer: _tapGestureRecognizer,
                    text: "Login Now",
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

  Widget _buildPasswordInputFilled({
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
        keyboardType: .visiblePassword,
        obscureText: _showPassword,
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
            ),
            suffixIcon: IconButton(
                onPressed: () => setState(() => _showPassword = !_showPassword),
                icon: Icon(
                    _showPassword
                        ? CupertinoIcons.eye
                        : CupertinoIcons.eye_slash
                )
            )
        )
    );
  }
}

