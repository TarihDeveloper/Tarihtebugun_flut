import 'package:flutter/material.dart';
import 'screen/soru_screen.dart';
import 'screen/ana_screen.dart';
import 'data/ads_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AdsManager.initAndPreload();

  runApp(const TarihteBugunApp());
}

class TarihteBugunApp extends StatelessWidget {
  const TarihteBugunApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tarihte Bugün',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const RootScreen(),
    );
  }
}

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  bool basladi = false;

  void onBasla() {
    setState(() {
      basladi = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!basladi) {
      return SoruScreen(onBasla: onBasla);
    }

    return const AnaScreen();
  }
}