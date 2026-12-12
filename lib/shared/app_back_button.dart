import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BackButton(
      style: ButtonStyle(
          side: WidgetStatePropertyAll(
            BorderSide(
                color: AppColors.primaryBorderColor,
                width: 1
            ),
          ),
          shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                  borderRadius: .circular(12)
              )
          ),
          iconSize: WidgetStatePropertyAll(20)
      ),
    );
  }
}

