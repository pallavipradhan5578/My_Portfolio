import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_font_styles.dart';
import '../../core/constants/app_strings.dart';



class ServiceWidget extends StatelessWidget {
  const ServiceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isMobile = screenWidth < 900; // 900px se niche mobile/tablet layout

    return Column(
      children: [
        _myServiceTextView(isMobile),
        const SizedBox(height: 15.0),

        // Subtitle width adjustment
        SizedBox(
          width: isMobile ? screenWidth * 0.9 : screenWidth / 3,
          child: Text(
            AppStrings.myServiceSubTitle,
            style: TextStyle(
                fontSize: isMobile ? 14 : 16,
                color: AppColors.lightGreyColor
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 40.0),

        // Cards view
        _serviceCardsView(context, isMobile),
      ],
    );
  }

  Widget _myServiceTextView(bool isMobile) {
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
          capitalizeFirstLetter(AppStrings.service.toLowerCase()),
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

  Widget _serviceCardsView(BuildContext context, bool isMobile) {
    // List of services
    final services = [
      {
        "title": "Cross-Platform Development",
        "desc": "Built dynamic and responsive mobile applications using Flutter's single codebase to deliver consistent experiences across Android and iOS platforms.",
        "icon": Icons.apple
      },
      {
        "title": "API & Backend Connectivity",
        "desc": "Integrated RESTful APIs to enable seamless data communication between frontend and backend systems, ensuring real-time updates.",
        "icon": Icons.api
      },
      {
        "title": "Custom UI/UX Design",
        "desc": "Designed and implemented visually appealing, user-friendly interfaces tailored to enhance user engagement and client requirements.",
        "icon": Icons.design_services
      },
    ];

    if (isMobile) {

      return Column(
        children: services.map((s) => Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: _serviceCard(
            context,
            title: s['title'] as String,
            description: s['desc'] as String,
            icon: s['icon'] as IconData,
            isMobile: true,
          ),
        )).toList(),
      );
    } else {
      // Web Layout: Side-by-side (Row)
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: services.map((s) => Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: _serviceCard(
              context,
              title: s['title'] as String,
              description: s['desc'] as String,
              icon: s['icon'] as IconData,
              isMobile: false,
            ),
          ),
        )).toList(),
      );
    }
  }

  Widget _serviceCard(BuildContext context,
      {required String title, required String description, required IconData icon, required bool isMobile}) {
    return Container(

        constraints: BoxConstraints(minHeight: isMobile ? 250 : 350),
        decoration: BoxDecoration(
            color: AppColors.bgColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ]),
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: AppColors.yellowColor,
                size: isMobile ? 50 : 70,
              ),
              const SizedBox(height: 20),
              Text(
                title,
                style: AppFontStyles.bigBodyTextStyle.copyWith(
                  fontSize: isMobile ? 20 : 24,
                  color: AppColors.boldWhiteColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 15),
              Text(
                description,
                style: AppFontStyles.bodyTextStyle.copyWith(
                  color: AppColors.lightGreyColor,
                  fontSize: isMobile ? 13 : 15,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ));
  }
}
