import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:prtofolio/devfolio/provider/app_provider.dart';
import 'package:prtofolio/devfolio/provider/drawer_provider.dart';
import 'package:prtofolio/devfolio/provider/scroll_provider.dart';
import 'package:prtofolio/devfolio/sections/main/main_section.dart';
import 'package:url_strategy/url_strategy.dart';
import 'package:prtofolio/devfolio/configs/core_theme.dart' as theme;


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: 'AIzaSyB4BJqQoUlfTcglQKtNKXosOcZHgG1Q42A',
      appId: '1:76963995650:android:5dfc1f564183d20719c71b',
      messagingSenderId: '76963995650',
      projectId: 'web-pro-7227e',
      storageBucket: "web-pro-7227e.appspot.com" ,
    ),
  );
  setPathUrlStrategy();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
        ChangeNotifierProvider(create: (_) => DrawerProvider()),
        ChangeNotifierProvider(create: (_) => ScrollProvider()),
      ],
      child: Consumer<AppProvider>(
        builder: (context, value, _) => MaterialChild(
          provider: value,
        ),
      ),
    );
  }
}

class MaterialChild extends StatefulWidget {
  final AppProvider provider;
  const MaterialChild({super.key, required this.provider});

  @override
  State<MaterialChild> createState() => _MaterialChildState();
}

class _MaterialChildState extends State<MaterialChild> {
  void initAppTheme() {
    final appProviders = AppProvider.state(context);
    appProviders.init();
  }

  @override
  void initState() {
    initAppTheme();
    super.initState();
  }
 /////// protofilo aaraabic
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      debugShowCheckedModeBanner: false,
      title: 'Mohammed Bawazir',
      theme: theme.themeLight,   
      darkTheme: theme.themeDark,
      themeMode: widget.provider.themeMode,
      initialRoute: "/",
      routes: {  
        "/": (context) => const MainPage(),
      },
    );   
  }
}