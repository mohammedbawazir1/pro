import 'package:flutter/material.dart';
import 'package:prtofolio/devfolio/configs/app_dimensions.dart';
import 'package:prtofolio/devfolio/configs/app_typography.dart';
import 'package:prtofolio/devfolio/configs/space.dart';
import 'package:prtofolio/devfolio/constants.dart';
import 'package:prtofolio/devfolio/sections/portfolio/seee.dart';
import 'package:prtofolio/devfolio/utils/project_utils.dart';
import 'package:prtofolio/devfolio/utils/utils.dart';
import 'package:prtofolio/devfolio/widget/custom_text_heading.dart';
import 'package:prtofolio/devfolio/widget/project_card.dart';

class PortfolioDesktop extends StatefulWidget {
  const PortfolioDesktop({super.key});

  @override
  State<PortfolioDesktop> createState() => _PortfolioDesktopState();
}

class _PortfolioDesktopState extends State<PortfolioDesktop> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: Space.h!,
      child: ProjectsSection(), // استبدال قسم البورتفوليو بقسم المشاريع الجديد
    );
  }
}
