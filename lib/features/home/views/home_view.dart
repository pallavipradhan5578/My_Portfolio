

import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../widgets/about_widget.dart';
import '../../widgets/app_bar_widget.dart';
import '../../widgets/contact_me_widget.dart';
import '../../widgets/experience_widget.dart';
import '../../widgets/introduction_widget.dart';
import '../../widgets/portfolio_widget.dart';
import '../../widgets/service_widget.dart';


class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ScrollController _scrollController = ScrollController();

  // Har section ke liye unique key
  final List<GlobalKey> _sectionKeys = List.generate(6, (index) => GlobalKey());
  int _currentIndex = 0;

  // Function: Tap karne par us section tak scroll karega
  void _scrollToSection(int index) {
    final context = _sectionKeys[index].currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {

    });
  }

  @override
  Widget build(BuildContext context) {

    double screenWidth = MediaQuery.of(context).size.width;
    bool isMobile = screenWidth < 800;
    double horizontalPadding = isMobile ? 20.0 : 100.0;

    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBarWidget(
          currentIndex: _currentIndex,
          onMenuClick: (index) { // Fixed: matching the parameter name
            setState(() {
              _currentIndex = index;
            });
            _scrollToSection(index); // This calls your scroll logic
          },
        ),
      ),
      drawer: isMobile ? Drawer(backgroundColor: AppColors.primaryColor,
        child: ListView(
          children: [
            _drawerItem(0, "Home"),
            _drawerItem(1, "About"),
            _drawerItem(2, "Services"),
            _drawerItem(3, "Portfolio"),
            _drawerItem(4, "Experience"),
            _drawerItem(5, "Contact"),
          ],
        ),
      ) : null,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // 1. Introduction
            Padding(
              key: _sectionKeys[0],
              padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: isMobile ? 50.0 : 100.0
              ),
              child: IntroductionWidget(scrollController: _scrollController),
            ),

            // 2. About
            Container(
              key: _sectionKeys[1],
              color: AppColors.bgColor,
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 50, horizontal: horizontalPadding),
              child: AboutWidget(scrollController: _scrollController),
            ),

            // 3. Service
            Padding(
              key: _sectionKeys[2],
              padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: 50.0
              ),
              child: const ServiceWidget(),
            ),

            // 4. Portfolio
            Container(
              key: _sectionKeys[3],
              color: AppColors.bgColor,
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 50, horizontal: horizontalPadding),
              child: PortfolioWidget(),
            ),

            // 5. Experience
            Padding(
              key: _sectionKeys[4],
              padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: 50.0
              ),
              child: const ExperienceWidget(),
            ),

            // 6. Contact
            Container(
              key: _sectionKeys[5],
              color: AppColors.bgColor,
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 50, horizontal: horizontalPadding),
              child: const ContactMeWidget(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(int index, String title) {
    return ListTile(
      title: Text(title,style: TextStyle(color: AppColors.whiteColor ),),
      onTap: () {
        Navigator.pop(context); // Close drawer
        _scrollToSection(index);
      },
    );
  }
}