import 'package:flutter/material.dart';
import 'package:modern_auth_app_design/core/app_assets.dart';
import 'package:modern_auth_app_design/features/auth/login_screen.dart';

import '../../core/app_colors.dart';

class NewPasswordSuccessScreen extends StatefulWidget {
  const NewPasswordSuccessScreen({super.key});

  @override
  State<NewPasswordSuccessScreen> createState() => _NewPasswordSuccessScreenState();
}

class _NewPasswordSuccessScreenState extends State<NewPasswordSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const .symmetric(horizontal: 22.0),
          child: Column(
            mainAxisSize: .min,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppAssets.successMarkIcon)
                  )
                ),
              ),

              Padding(
                padding: const .only(top: 36.0, bottom: 40),
                child: Column(
                  children: [
                    Text(
                      "Password Changed!",
                      style: TextStyle(
                        color: AppColors.primaryDarkColor,
                        fontWeight: .bold,
                        fontSize: 26
                      ),
                    ),

                    const SizedBox(height: 8.0),

                    Text(
                      "Your password has been changed\nsuccessfully.",
                      style: TextStyle(
                        color: AppColors.primaryGreyColor,
                        fontSize: 16
                      ),
                      textAlign: .center,
                    ),
                  ],
                ),
              ),

              SizedBox(
                width: .infinity,
                child: FilledButton(
                  onPressed: () {
                    ///Todo: Back to login
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (builder) => const LoginScreen(showBackButton: true)),
                      (_) => false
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
                      "Back to Login",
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
    );
  }
}

