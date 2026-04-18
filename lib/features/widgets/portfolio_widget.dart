import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_font_styles.dart';
import '../../core/constants/app_strings.dart';


class PortfolioWidget extends StatelessWidget {
  PortfolioWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;


    bool isMobile = screenWidth < 700;
    bool isTablet = screenWidth >= 700 && screenWidth < 1100;

    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 20.0 : 100.0,
          vertical: 50.0
      ),
      child: Column(
        children: [
          _myPortfolioTextView(isMobile),
          const SizedBox(height: 15),


          SizedBox(
            width: isMobile ? screenWidth : screenWidth / 2.5,
            child: Text(
              AppStrings.myPortfolioDescription,
              style: AppFontStyles.bodyTextStyle.copyWith(
                color: AppColors.lightGreyColor,
                fontSize: isMobile ? 14 : 16,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 40),

          _appScreenshotsView(context, isMobile, isTablet),
        ],
      ),
    );
  }

  Widget _myPortfolioTextView(bool isMobile) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppStrings.my,
          style: AppFontStyles.bigBodyTextStyle.copyWith(
            color: AppColors.boldWhiteColor,
            fontSize: isMobile ? 30 : 40,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          capitalizeFirstLetter(AppStrings.portfolio.toLowerCase()),
          style: AppFontStyles.bigBodyTextStyle.copyWith(
            color: AppColors.yellowColor,
            fontSize: isMobile ? 30 : 40,
          ),
        ),
      ],
    );
  }

  String capitalizeFirstLetter(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  Widget _appScreenshotsView(BuildContext context, bool isMobile, bool isTablet) {
    // Screenshots list
    final List<String> screenshotPaths = [
      'assets/screenshots/1.png',
      'assets/screenshots/2.png',
      'assets/screenshots/3.png',
      'assets/screenshots/4.png',
      'assets/screenshots/5.png',
      'assets/screenshots/6.png',
    ];


    int crossAxisCount = isMobile ? 2 : (isTablet ? 4 : 6);

    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        childAspectRatio: 0.5,
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
      ),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: screenshotPaths.length,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.0),
            child: Image.asset(
              screenshotPaths[index],
              fit: BoxFit.cover,

              errorBuilder: (context, error, stackTrace) => Container(
                color: Colors.grey[900],
                child: const Icon(Icons.image_not_supported, color: Colors.white24),
              ),
            ),
          ),
        );
      },
    );
  }
}