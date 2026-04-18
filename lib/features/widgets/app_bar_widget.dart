import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_font_styles.dart';
import '../../core/constants/app_strings.dart';







class AppBarWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onMenuClick;

  const AppBarWidget({
    super.key,
    required this.currentIndex,
    required this.onMenuClick,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    // Breakpoint for Web vs Mobile/Tablet
    bool isMobile = screenWidth < 1150;

    return AppBar(
      backgroundColor: AppColors.bgColor,
      elevation: 0,
      centerTitle: false,

      titleSpacing: isMobile ? 15 : 60,

      title: _titleView(),


      actions: isMobile ? null : [
        _subTitleView(),
        const SizedBox(width: 40),
      ],
    );
  }

  Widget _titleView() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [

        Flexible(
          child: Text(
            AppStrings.about,
            style: AppFontStyles.appBarTitleStyle,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          AppStrings.me,
          style: AppFontStyles.appBarTitleStyle
              .copyWith(color: AppColors.yellowColor),
        ),
      ],
    );
  }

  Widget _subTitleView() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _subTitleText(text: AppStrings.home, index: 0),
        const SizedBox(width: 15),
        _subTitleText(text: "ABOUT", index: 1),
        const SizedBox(width: 15),
        _subTitleText(text: AppStrings.service, index: 2),
        const SizedBox(width: 15),
        _subTitleText(text: AppStrings.portfolio, index: 3),
        const SizedBox(width: 15),
        _subTitleText(text: "EXPERIENCE", index: 4),
        const SizedBox(width: 15),
        _subTitleText(text: AppStrings.contact, index: 5),
      ],
    );
  }

  Widget _subTitleText({required String text, required int index}) {
    bool isSelected = currentIndex == index;

    return InkWell(
      onTap: () => onMenuClick(index),
      hoverColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: isSelected
                ? AppFontStyles.appBarSubTitleStyle.copyWith(
              color: AppColors.yellowColor,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            )
                : AppFontStyles.appBarSubTitleStyle.copyWith(fontSize: 13),
          ),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 4),
              height: 2,
              width: 15,
              color: AppColors.yellowColor,
            )
        ],
      ),
    );
  }
}