import 'package:flutter/material.dart';
import 'package:prtofolio/devfolio/responsive/responsive.dart';
import 'package:prtofolio/devfolio/sections/contact/contact_desktop.dart';
import 'package:prtofolio/devfolio/sections/contact/contact_mobile.dart';

class Contact extends StatelessWidget {
  const Contact({super.key});

  @override
  Widget build(BuildContext context) {
    return const Responsive(
      mobile: ContactMobileTab(),
      tablet: ContactMobileTab(),
      desktop: ContactDesktop(),
    );
  }
}
