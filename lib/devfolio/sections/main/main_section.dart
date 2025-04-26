
import 'package:provider/provider.dart';
import 'package:prtofolio/devfolio/animations/entrance_fader.dart';
import 'package:prtofolio/devfolio/configs/app.dart';
import 'package:prtofolio/devfolio/configs/app_dimensions.dart';
import 'package:prtofolio/devfolio/configs/app_theme.dart';
import 'package:prtofolio/devfolio/configs/app_typography.dart';
import 'package:prtofolio/devfolio/configs/space.dart';
import 'package:prtofolio/devfolio/constants.dart';
import 'package:prtofolio/devfolio/provider/app_provider.dart';
import 'package:prtofolio/devfolio/provider/drawer_provider.dart';
import 'package:prtofolio/devfolio/provider/scroll_provider.dart';
import 'package:prtofolio/devfolio/responsive/responsive.dart';
import 'package:prtofolio/devfolio/sections/main/widgets/contacct_dialog.dart';
import 'package:prtofolio/devfolio/utils/navbar_utils.dart';
import 'package:prtofolio/devfolio/utils/utils.dart';
import 'package:prtofolio/devfolio/widget/arrow_on_top.dart';
import 'package:prtofolio/devfolio/widget/navbar_actions_button.dart';
import 'package:prtofolio/devfolio/widget/navbar_logo.dart';

import 'package:universal_html/html.dart' as html;
import 'package:flutter/material.dart';

part 'widgets/_navbar_desktop.dart';
part 'widgets/_mobile_drawer.dart';
part 'widgets/_body.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  void _showContactDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const ContactDialog();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    App.init(context);
    final drawerProvider = Provider.of<DrawerProvider>(context);

    return Scaffold(
      key: drawerProvider.key,
      extendBodyBehindAppBar: true,
      drawer: !Responsive.isDesktop(context) ? const _MobileDrawer() : null,
      body: SafeArea(
        child: Stack(
          children: [
            const _Body(),
            const ArrowOnTop(),
            Responsive.isTablet(context) || Responsive.isMobile(context)
                ? const _NavBarTablet()
                : const _NavbarDesktop(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showContactDialog,
        backgroundColor: AppTheme.c!.primary,
        child: const Icon(Icons.contact_mail),
        tooltip: "Get in touch",
      ),
    );
  }
}
