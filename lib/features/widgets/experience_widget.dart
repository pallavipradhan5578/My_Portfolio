import 'package:flutter/material.dart';
import '../../core/common_widgets/common_button.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_font_styles.dart';
import '../../core/constants/app_strings.dart';
class ExperienceWidget extends StatelessWidget {
  const ExperienceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isMobile = screenWidth < 800;

    return Column(
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        _myExperienceTextView(isMobile),
        const SizedBox(height: 15.0),
        Text(
          AppStrings.myExperienceDescription,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
              fontSize: isMobile ? 14 : 16,
              color: AppColors.lightGreyColor
          ),
        ),
        const SizedBox(height: 40.0),

        // Experiences List
        _buildExperienceTimeline(isMobile),
      ],
    );
  }

  Widget _myExperienceTextView(bool isMobile) {
    return Row(
      mainAxisAlignment: isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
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
          capitalizeFirstLetter(AppStrings.experience.toLowerCase()),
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

  Widget _buildExperienceTimeline(bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 15 : 30),
      decoration: BoxDecoration(
        color: AppColors.bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          _experienceItem(
            date: "OCT 2025 - Present",
            role: "Flutter Developer",
            company: "EEMOTRACK INDIA",
            desc: "As a Flutter Developer, I worked on complete feature development and optimization of mobile applications. I handled complex UI implementations, API integrations, and worked closely with backend teams.",
            isMobile: isMobile,
            isLast: false,
          ),
          _experienceItem(
            date: "MAR 2025 - AUG 2025",
            role: "Flutter Developer",
            company: "Playniya Pvt Ltd",
            desc: "Responsible for developing and maintaining cross-platform applications. Implementing UI designs, integrating REST APIs, and handling state management.",
            isMobile: isMobile,
            isLast: false,
          ),
          _experienceItem(
            date: "FEB 2024 - FEB 2025",
            role: "Flutter Trainee",
            company: "Beritrave Technologies",
            desc: "Worked on Flutter fundamentals, assisted in UI development, and supported the team in daily development tasks and bug fixes.",
            isMobile: isMobile,
            isLast: true, // Last item line nahi dikhayega
          ),
        ],
      ),
    );
  }

  Widget _experienceItem({
    required String date,
    required String role,
    required String company,
    required String desc,
    required bool isMobile,
    required bool isLast,
  }) {
    return IntrinsicHeight( // Taaki vertical line text ke barabar lamba ho
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Vertical Timeline Line & Dot
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: AppColors.yellowColor,
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AppColors.yellowColor.withOpacity(0.3),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 20),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: AppFontStyles.bodyTextStyle.copyWith(
                    color: AppColors.yellowColor,
                    fontSize: isMobile ? 12 : 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  role,
                  style: AppFontStyles.bigBodyTextStyle.copyWith(
                    color: AppColors.boldWhiteColor,
                    fontSize: isMobile ? 20 : 24,
                  ),
                ),
                Text(
                  company,
                  style: AppFontStyles.bodyTextStyle.copyWith(
                    color: AppColors.lightGreyColor,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  desc,
                  style: AppFontStyles.bodyTextStyle.copyWith(
                    color: AppColors.lightGreyColor.withOpacity(0.8),
                    fontSize: isMobile ? 13 : 15,
                  ),
                ),
                const SizedBox(height: 30), // Gap between items
              ],
            ),
          ),
        ],
      ),
    );
  }
}