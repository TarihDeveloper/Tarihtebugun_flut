import 'dart:io';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/other_app_item.dart';

class OtherAppsScreen extends StatefulWidget {
  const OtherAppsScreen({super.key});

  @override
  State<OtherAppsScreen> createState() => _OtherAppsScreenState();
}

class _OtherAppsScreenState extends State<OtherAppsScreen> {
  final List<OtherAppItem> apps = [
    OtherAppItem(
      title: "Tarih Soru Bankası: Hazırlık",
      subtitle: "Konu testleri • Denemeler • Hap bilgiler",
      packageName: "com.kadiryolcu.tarih_soru_bankasi",
      imagePath: "assets/images/ic_app_tarih.png",
    ),
    OtherAppItem(
      title: "Coğrafya Soru Bankası Hazırlık",
      subtitle: "Konu testleri • Denemeler • Hap bilgiler",
      packageName: "com.kadiryolcu.cografya_soru_bankasi",
      imagePath: "assets/images/ic_app_cografya.png",
    ),
    OtherAppItem(
      title: "Vatandaşlık Soru Bankası Hazırlık",
      subtitle: "Konu testleri • Denemeler • Hap bilgiler",
      packageName: "com.kadiryolcu.vatandaslik_soru_bankasi",
      imagePath: "assets/images/ic_app_vatandaslik.png",
    ),
  ];

  Future<void> openStore(String packageName) async {
    final marketUri = Uri.parse("market://details?id=$packageName");
    final webUri = Uri.parse("https://play.google.com/store/apps/details?id=$packageName");

    if (Platform.isAndroid) {
      if (await canLaunchUrl(marketUri)) {
        await launchUrl(marketUri, mode: LaunchMode.externalApplication);
        return;
      }
    }

    await launchUrl(webUri, mode: LaunchMode.externalApplication);
  }

  Widget appCard(OtherAppItem app) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => openStore(app.packageName),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.86),
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.14),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
            border: Border.all(
              color: Colors.white.withOpacity(0.45),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    app.imagePath,
                    width: 54,
                    height: 54,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9DDF5),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.apps, color: Color(0xFF6A1B9A)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        app.title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B1B1B),
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        app.subtitle,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF666666),
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  height: 42,
                  child: ElevatedButton(
                    onPressed: () => openStore(app.packageName),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8E2BC6),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      "İNDİR",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EEF7),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/bg_other_apps_image.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 4),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF1B1B1B)),
                    ),
                    const SizedBox(width: 2),
                    const Text(
                      "Diğer Uygulamalarımız",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1B1B1B),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                  children: [
                    ...apps.map(appCard),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}