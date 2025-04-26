import 'package:flutter/material.dart';
import 'package:prtofolio/devfolio/sections/about/about.dart';
import 'package:prtofolio/devfolio/sections/contact/contact.dart';
import 'package:prtofolio/devfolio/sections/home/home.dart';
import 'package:prtofolio/devfolio/sections/portfolio/portfolio.dart';
import 'package:prtofolio/devfolio/sections/services/services.dart';
import 'package:prtofolio/devfolio/widget/footer.dart';

class StaticUtils {
  static const String hi = 'assets/hi.gif';
  static const String logo1024 = 'assets/app/1024.png';

  // photos
  static const String mobilePhoto = 'assets/photos/777.png';
  static const String coloredPhoto = 'assets/photos/777.png';
  static const String blackWhitePhoto = 'assets/photos/777.png';

  // work
  static const String dsc = 'assets/work/dsc.png';
  static const String sastaticket = 'assets/work/st.png';
  static const String university = 'assets/work/cui.png';
  static const String fullterIsb = 'assets/work/flutterIsl.png';

  // services
  static const String uiux = 'assets/services/ui.png';
  static const String blog = 'assets/services/blog.png';
  static const String appDev = 'assets/services/app.png';
  static const String rapid = 'assets/services/rapid.png';
  static const String openSource = 'assets/services/open.png';
  static const String openSourceBlack = 'assets/services/open_b.png';

  static const List<String> socialIconURL = [
    "assets/instagram.png",
    "assets/facebook.png",
    "assets/linkedin.png",
    "assets/github.png"
  ];

  static const List<String> socialLinks = [
    "https://facebook.com/mhmzdev",
    "https://instagram.com/mhmzdev",
    "https://twitter.com/mhmzdev",
    "https://linkedin.com/in/mhmzdev",
    "https://github.com/mhmzdev",
    "https://mhmzdev.medium.com"
  ];

  static const String resume =
      'https://drive.google.com/file/d/1bDNNrkQtNVJbXcdwMSx0crQQvAF_nMwV/view?usp=sharing';

  static const String gitHub = 'https://github.com/mhmzdev';
}

class BodyUtils {
  static const List<Widget> views = [
    HomePage(),
    About(),
    Services(),
    Portfolio(),
    Contact(),
    Footer(),
  ];
}
