import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/common_widgets/common_button.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_font_styles.dart';
import '../../core/constants/app_strings.dart';

class ContactMeWidget extends StatelessWidget {
  const ContactMeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth <= 800;
    final horizontalPadding = isMobile ? 20.0 : 100.0;
    final infoWidth = isMobile ? screenWidth * 0.9 : screenWidth / 3;

    return Padding(
      padding:
      EdgeInsets.fromLTRB(horizontalPadding, 50, horizontalPadding, 50),
      child: Column(
        children: [
          _contactMeTextView(),
          const SizedBox(height: 10),
          SizedBox(
            width: infoWidth,
            child: const Text(
              AppStrings.myContactDescription,
              style: AppFontStyles.appBarSubTitleStyle,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 50),
          isMobile
              ? Column(
            children: [
              _myPersonalInfo(),
              const SizedBox(height: 30),
              _inquiryView(),
            ],
          )
              : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _myPersonalInfo()),
              const SizedBox(width: 50),
              Expanded(child: _inquiryView()),
            ],
          ),
          const SizedBox(height: 50),
          Text(
            AppStrings.socialMedia,
            style: AppFontStyles.bigBodyTextStyle
                .copyWith(color: AppColors.boldWhiteColor, fontSize: 20),
          ),
          const SizedBox(height: 20),

          /// Social Icons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => _launchExternal(
                  Uri.parse(
                    "https://www.linkedin.com/in/pallavi-kumari-67168b316/",
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.all(8), // better touch area
                  decoration: BoxDecoration(
                    color: AppColors.textFieldBgColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Image.asset(
                    'assets/screenshots/linkedin.png',
                    height: 35,
                    width: 35,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 30),
              GestureDetector(
                onTap: () => _launchExternal(
                  Uri.parse("https://github.com/pallavipradhan5578"),
                ),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.textFieldBgColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Image.asset(
                    'assets/screenshots/github.png',
                    height: 35,
                    width: 35,

                  ),
                ),
              ),
            ],
          )


        ],
      ),
    );
  }

  // ================= TEXT HEADER =================
  Widget _contactMeTextView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          _capitalize(AppStrings.contact),
          style: AppFontStyles.bigBodyTextStyle
              .copyWith(color: AppColors.boldWhiteColor),
        ),
        const SizedBox(width: 8),
        Text(
          AppStrings.me.replaceAll(".", ""),
          style: AppFontStyles.bigBodyTextStyle
              .copyWith(color: AppColors.yellowColor),
        ),
      ],
    );
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }


  Widget _myPersonalInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(AppStrings.address,
                style: AppFontStyles.bodyTextStyle
                    .copyWith(color: AppColors.yellowColor)),
            const SizedBox(width: 5),
            Text(
              "Patna, Bihar",
              style: AppFontStyles.bodyTextStyle
                  .copyWith(color: AppColors.boldWhiteColor),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.email,
                style: AppFontStyles.bodyTextStyle
                    .copyWith(color: AppColors.yellowColor)),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                "pallavipradhan5578@gmail.com",
                style: AppFontStyles.bodyTextStyle.copyWith(
                  color: AppColors.boldWhiteColor,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ================= CONTACT FORM =================
  Widget _inquiryView() {
    final nameController = TextEditingController();
    final messageController = TextEditingController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: nameController,
          style: AppFontStyles.bodyTextStyle,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.textFieldBgColor,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
            hintText: "Name",
            hintStyle: AppFontStyles.bodyTextStyle
                .copyWith(color: AppColors.lightGreyColor),
          ),
        ),
        const SizedBox(height: 15),
        TextField(
          controller: messageController,
          maxLines: 10,
          style: AppFontStyles.bodyTextStyle,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.textFieldBgColor,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
            hintText: "Message",
            hintStyle: AppFontStyles.bodyTextStyle
                .copyWith(color: AppColors.lightGreyColor),
          ),
        ),
        const SizedBox(height: 15),

        /// SEND EMAIL BUTTON
        CommonButton(
          onPressed: () {
            final Uri emailUri = Uri(
              scheme: 'mailto',
              path: 'pallavipradhan5578@gmail.com',
              queryParameters: {
                'subject': 'Message from ${nameController.text}',
                'body': messageController.text,
              },
            );
            _launchExternal(emailUri);
          },
        ),
      ],
    );
  }


  Future<void> _launchExternal(Uri uri) async {
    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      debugPrint("Could not launch $uri");
    }
  }
}


