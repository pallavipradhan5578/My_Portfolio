import 'package:flutter/material.dart';
import '../../core/common_widgets/common_button.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_font_styles.dart';
import '../../core/constants/app_strings.dart';

class IntroductionWidget extends StatelessWidget {
  final ScrollController scrollController;
  const IntroductionWidget({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {

    double screenWidth = MediaQuery.of(context).size.width;
    bool isMobile = screenWidth < 800;

    return isMobile
        ? Column(
      children: [
        _profileImage(context, isMobile),
        const SizedBox(height: 40),
        _textContent(isMobile),
      ],
    )
        : Row( // Web Layout
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(flex: 3, child: _textContent(isMobile)),
        const SizedBox(width: 50),
        Expanded(flex: 2, child: _profileImage(context, isMobile)),
      ],
    );
  }


  Widget _textContent(bool isMobile) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.welcome,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: AppFontStyles.bodyTextStyle.copyWith(
            color: AppColors.yellowColor,
            fontSize: isMobile ? 16 : 20,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          AppStrings.name,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: AppFontStyles.bigBodyTextStyle.copyWith(
            fontSize: isMobile ? 32 : 55,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "I am a Flutter Developer with a strong foundation in building cross-platform mobile applications and a passion for creating smooth, user-friendly experiences.",
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: AppFontStyles.bodyTextStyle.copyWith(
            color: AppColors.lightGreyColor,
            fontSize: isMobile ? 14 : 18,
          ),
        ),
        const SizedBox(height: 30),
        CommonButton(
          onPressed: () {
            // Scroll to bottom (Contact section)
            scrollController.animateTo(
              scrollController.position.maxScrollExtent,
              duration: const Duration(seconds: 1),
              curve: Curves.easeInOut,
            );
          },
        )
      ],
    );
  }

  // Profile Image Container
  Widget _profileImage(BuildContext context, bool isMobile) {
    double screenWidth = MediaQuery.of(context).size.width;

    double size = isMobile ? screenWidth * 0.6 : screenWidth / 4;

    return Center(
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.yellowColor.withOpacity(0.2),
              blurRadius: 20,
              spreadRadius: 5,
            )
          ],
          image: const DecorationImage(
            image: NetworkImage('https://i.postimg.cc/N0sXbN2s/profile.png'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}