import 'package:flutter/material.dart';
import 'package:prtofolio/devfolio/responsive/responsive.dart';
import 'package:prtofolio/devfolio/sections/portfolio/portfolio_desktop.dart';
import 'package:prtofolio/devfolio/sections/portfolio/portfolio_mobile.dart';

class Portfolio extends StatelessWidget {
  const Portfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return  Responsive(
      mobile: ProjectsSectionMobile(),
      tablet: ProjectsSectionMobile(),
      desktop: PortfolioDesktop(),
    );
  }
}
