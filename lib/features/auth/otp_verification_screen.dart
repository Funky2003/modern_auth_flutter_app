import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../shared/app_back_button.dart';
import 'create_new_password_screen.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _otpControllerOne = .new();
  final TextEditingController _otpControllerTwo = .new();
  final TextEditingController _otpControllerThree = .new();
  final TextEditingController _otpControllerFour = .new();

  final FocusNode _otpFocusNodeOne = .new();
  final FocusNode _otpFocusNodeTwo = .new();
  final FocusNode _otpFocusNodeThree = .new();
  final FocusNode _otpFocusNodeFour = .new();
  
  List<ControllerAndNode> controllersAndNodes = [];

  late TapGestureRecognizer _tapGestureRecognizer;

  bool _isVerifyingOTP = false;

  void _disposeResources() {
    _otpControllerOne.dispose();
    _otpControllerTwo.dispose();
    _otpControllerThree.dispose();
    _otpControllerFour.dispose();

    _otpFocusNodeOne.dispose();
    _otpFocusNodeTwo.dispose();
    _otpFocusNodeThree.dispose();
    _otpFocusNodeFour.dispose();

    _tapGestureRecognizer.dispose();
  }

  @override
  void initState() {
    _tapGestureRecognizer = TapGestureRecognizer()..onTap = () {
      ///Todo: Resend OTP
    };

    controllersAndNodes.addAll([
      ControllerAndNode(controller: _otpControllerOne, node: _otpFocusNodeOne, nextNode: _otpFocusNodeTwo),
      ControllerAndNode(controller: _otpControllerTwo, node: _otpFocusNodeTwo, nextNode: _otpFocusNodeThree),
      ControllerAndNode(controller: _otpControllerThree, node: _otpFocusNodeThree, nextNode: _otpFocusNodeFour),
      ControllerAndNode(controller: _otpControllerFour, node: _otpFocusNodeFour)
    ]);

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
            padding: const .symmetric(horizontal: 14.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Padding(
                  padding: const .only(left: 8.0),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      AppBackButton(),
                      const SizedBox(height: 28),

                      Text(
                        "OTP Verification",
                        style: TextStyle(
                            fontWeight: .bold,
                            fontSize: 30,
                            color: AppColors.primaryDarkColor
                        ),
                      ),
                      Text(
                        "Enter the verification code we just sent on your\nemail address.",
                        style: TextStyle(
                            fontWeight: .w500,
                            fontSize: 16,
                            color: AppColors.primaryGreyColor
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const .symmetric(vertical: 32),
                  child: Form(
                    key: _formKey,
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        ...controllersAndNodes.map((data) {
                          return Expanded(
                            child: SizedBox(
                              height: 60,
                              child: Padding(
                                padding: const .symmetric(horizontal: 8.0),
                                child: _buildInputFilled(
                                  controller: data.controller,
                                  focusNode: data.node,
                                  nextFocusNode: data.nextNode
                                ),
                              )
                            ),
                          );
                        })
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const .symmetric(horizontal: 8.0),
                  child: SizedBox(
                    width: .infinity,
                    child: FilledButton(
                        onPressed: () {
                          ///Todo: Verify OTP
                        },
                        style: FilledButton.styleFrom(
                            padding: const .symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: .circular(8)
                            ),
                            backgroundColor: AppColors.primaryDarkColor
                        ),
                        child: _isVerifyingOTP
                            ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator.adaptive(
                            backgroundColor: Colors.white,
                          ),
                        )
                            : Text(
                          "Verify",
                          style: TextStyle(
                              fontWeight: .w600
                          ),
                        )
                    ),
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
                    text: "Didn't receive code? "
                ),
                TextSpan(
                    recognizer: _tapGestureRecognizer,
                    text: "Resend",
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
      onChanged: (val) async {
        setState(() {});

        if (val.isNotEmpty && nextFocusNode != null) FocusScope.of(context).requestFocus(nextFocusNode);

        if (controller == _otpControllerTwo && _otpControllerTwo.text.isEmpty) {
          FocusScope.of(context).requestFocus(_otpFocusNodeOne);
        } else if (controller == _otpControllerThree && _otpControllerThree.text.isEmpty) {
          FocusScope.of(context).requestFocus(_otpFocusNodeTwo);
        } else if (controller == _otpControllerFour && _otpControllerFour.text.isEmpty) {
          FocusScope.of(context).requestFocus(_otpFocusNodeThree);
        }

        if (controller == _otpControllerFour && _otpControllerFour.text.isNotEmpty) {
          FocusScope.of(context).unfocus();
          setState(() => _isVerifyingOTP = true);

          ///Todo: Simulate network request
          await Future.delayed(Duration(seconds: 3));
          setState(() => _isVerifyingOTP = false);

          if (mounted) {
            Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (builder) => const CreateNewPasswordScreen())
            );
          }
        }
      },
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
                  color: controller.text.isNotEmpty
                      ? AppColors.primaryGreenColor
                      : AppColors.primaryBorderColor,
                  width: 1
              ),
              borderRadius: .circular(8)
          ),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: controller.text.isNotEmpty
                      ? AppColors.primaryGreenColor
                      : AppColors.primaryBorderColor,
                  width: 1
              ),
              borderRadius: .circular(8)
          ),
          filled: true,
          fillColor: AppColors.primaryTextFilledColor,
          counterText: ''
      ),
      textAlign: .center,
      style: TextStyle(
        color: AppColors.primaryDarkColor,
        fontSize: 22,
        fontWeight: .bold
      ),
      cursorColor: AppColors.primaryDarkColor,
      maxLength: 1,
      maxLines: 1,
      validator: (val) {
        if (val is !int) {
          return "Only Numbers Are Allowed!";
        }
        return null;
      },
    );
  }
}

class ControllerAndNode {
  final TextEditingController controller;
  final FocusNode node;
  final FocusNode? nextNode;

  const ControllerAndNode({required this.controller, required this.node, this.nextNode});
}