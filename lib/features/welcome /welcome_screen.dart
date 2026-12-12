import 'package:flutter/material.dart';
import 'package:modern_auth_app_design/core/app_assets.dart';
import 'package:modern_auth_app_design/core/app_colors.dart';
import 'package:modern_auth_app_design/features/auth/register_screen.dart';

import '../auth/login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AppAssets.welcomeScreenBg)
                )
              ),
            ),
          ),

          Positioned(
            bottom: 0,
            left: 22,
            right: 22,
            child: SafeArea(
              child: Column(
                children: [
                  Container(
                    height: 100,
                    width: 140,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppAssets.fruzzDigitalImage)
                      )
                    ),
                  ),

                  Padding(
                    padding: const .symmetric(vertical: 46),
                    child: Column(
                      children: [
                        SizedBox(
                          width: .infinity,
                          child: FilledButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (builder) => const LoginScreen())
                            ),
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

                        const SizedBox(height: 16),

                        SizedBox(
                          width: .infinity,
                          child: TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (builder) => const RegisterScreen())
                            ),
                            style: TextButton.styleFrom(
                              padding: const .symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                  borderRadius: .circular(8)
                              ),
                              side: BorderSide(
                                color: AppColors.primaryDarkColor
                              )
                            ),
                            child: Text(
                              "Register",
                              style: TextStyle(
                                color: AppColors.primaryDarkColor,
                                fontWeight: .w600
                              ),
                            )
                          ),
                        ),
                      ],
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      ///Todo: Navigate to continue as guest screen
                    },
                    child: Text(
                      "Continue as guest",
                      style: TextStyle(
                        decoration: .underline,
                        decorationColor: AppColors.primaryGreenColor,
                        color: AppColors.primaryGreenColor,
                        fontWeight: .bold
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

