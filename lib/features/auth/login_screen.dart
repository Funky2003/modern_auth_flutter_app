import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:modern_auth_app_design/core/app_assets.dart';
import 'package:modern_auth_app_design/core/app_colors.dart';
import 'package:modern_auth_app_design/features/auth/forgot_password.dart';
import 'package:modern_auth_app_design/features/auth/register_screen.dart';
import 'package:modern_auth_app_design/shared/app_back_button.dart';

class LoginScreen extends StatefulWidget {

  final bool? showBackButton;

  const LoginScreen({super.key, this.showBackButton});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailTextEditingController = TextEditingController();
  final TextEditingController _passwordTextEditingController = TextEditingController();

  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  late TapGestureRecognizer _tapGestureRecognizer;

  bool _showPassword = true;

  void _disposeResources() {
    _emailTextEditingController.dispose();
    _passwordTextEditingController.dispose();

    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();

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
        MaterialPageRoute(builder: (builder) => const RegisterScreen())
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
                if (widget.showBackButton == null) ...[
                  AppBackButton(),
                ],
                const SizedBox(height: 28),

                Text(
                  "Welcome back! Glad\nto see you, Again!",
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
                          hintText: "Enter your email",
                          controller: _emailTextEditingController,
                          focusNode: _emailFocusNode,
                          nextFocusNode: _passwordFocusNode
                        ),

                        const SizedBox(height: 16),

                        _buildPasswordInputFilled(
                          hintText: "Enter your password",
                          controller: _passwordTextEditingController,
                          focusNode: _passwordFocusNode
                        ),

                        const SizedBox(height: 16),

                        Row(
                          mainAxisAlignment: .end,
                          children: [
                            GestureDetector(
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(builder: (builder) => const ForgotPassword())
                              ),
                              child: Text(
                                "Forgot password",
                                style: TextStyle(
                                  fontWeight: .w600,
                                  color: AppColors.primaryDarkGreyColor
                                ),
                              )
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),

                SizedBox(
                  width: .infinity,
                  child: FilledButton(
                      onPressed: () {
                        ///Todo: Login to the homepage
                      },
                      style: FilledButton.styleFrom(
                          padding: const .symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                              borderRadius: .circular(8)
                          ),
                          backgroundColor: AppColors.primaryDarkColor
                      ),
                      child: Text(
                        "Login",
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
                        "Or login with",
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
                            ///Todo: Login with this social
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
              text: "Don't have an account? "
            ),
            TextSpan(
              recognizer: _tapGestureRecognizer,
              text: "Register Now",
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

