import 'package:flutter/material.dart';
import '../../core/common_widgets/common_button.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_font_styles.dart';
import '../../core/constants/app_strings.dart';




class AboutWidget extends StatelessWidget {
  final ScrollController scrollController;
  const AboutWidget({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {

    double screenWidth = MediaQuery.of(context).size.width;
    bool isMobile = screenWidth < 900;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20.0 : 100.0,
          vertical: 50.0
      ),
      child: isMobile
          ? Column(
        children: [
          _imageView(context, isMobile),
          const SizedBox(height: 40),
          _contentView(context, isMobile),
        ],
      )
          : Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _imageView(context, isMobile),
          const SizedBox(width: 50),
          Expanded(child: _contentView(context, isMobile)),
        ],
      ),
    );
  }

  // Text aur Button wala hissa
  Widget _contentView(BuildContext context, bool isMobile) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        _aboutMeTextView(isMobile),
        const SizedBox(height: 15),
        Text(
          AppStrings.aboutMe,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: AppFontStyles.bodyTextStyle.copyWith(
            color: AppColors.lightGreyColor,
            fontSize: isMobile ? 14 : 16,
          ),
        ),
        const SizedBox(height: 30),
        CommonButton(
          onPressed: () {

            scrollController.animateTo(
              scrollController.position.maxScrollExtent,
              duration: const Duration(seconds: 1),
              curve: Curves.easeInOut,
            );
          },
        ),
      ],
    );
  }

  // Image Stack with Border
  Widget _imageView(BuildContext context, bool isMobile) {
    double screenWidth = MediaQuery.of(context).size.width;
    // Mobile par image thodi badi dikhegi relative to screen
    double imgSize = isMobile ? screenWidth * 0.6 : screenWidth / 3.8;

    return Stack(
      children: [
        // Yellow Border Container
        Padding(
          padding: const EdgeInsets.only(right: 15.0, top: 15.0),
          child: Container(
            height: imgSize,
            width: imgSize,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.yellowColor, width: isMobile ? 6 : 10),
            ),
          ),
        ),
        // Actual Profile Image
        Positioned(
          left: 15,
          bottom: 15,
          right: 0,
          top: 0,
          child: Container(
            height: imgSize,
            width: imgSize,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: const DecorationImage(
                image: NetworkImage('https://i.postimg.cc/N0sXbN2s/profile.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // "About Me" Title
  Widget _aboutMeTextView(bool isMobile) {
    return Row(
      mainAxisAlignment: isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        Text(
          AppStrings.about,
          style: AppFontStyles.bigBodyTextStyle.copyWith(
            color: AppColors.boldWhiteColor,
            fontSize: isMobile ? 32 : 45,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          AppStrings.me.replaceAll(".", ""),
          style: AppFontStyles.bigBodyTextStyle.copyWith(
            color: AppColors.yellowColor,
            fontSize: isMobile ? 32 : 45,
          ),
        ),
      ],
    );
  }
}