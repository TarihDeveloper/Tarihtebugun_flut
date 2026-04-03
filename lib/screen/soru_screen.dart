import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../models/soru.dart';
import '../data/repositories/soru_repository.dart';
import '../data/ads_manager.dart';
import 'other_apps_screen.dart';

class SoruScreen extends StatefulWidget {
  final VoidCallback onBasla;

  const SoruScreen({
    super.key,
    required this.onBasla,
  });

  @override
  State<SoruScreen> createState() => _SoruScreenState();
}

class _SoruScreenState extends State<SoruScreen> {
  final repo = SoruRepository();

  late Soru soru;
  String? secilenCevap;
  bool ipucuGoster = false;
  bool ipucuReklamiAciliyor = false;

  @override
  void initState() {
    super.initState();
    soru = repo.rastgeleSoru();
  }

  Color renk(String harf) {
    if (secilenCevap == null) return Colors.black87;

    if (harf == soru.dogruCevap) {
      return const Color(0xFF2E7D32);
    }

    if (harf == secilenCevap) {
      return const Color(0xFFC62828);
    }

    return Colors.black87;
  }

  void ipucuIste() {
    if (ipucuGoster || ipucuReklamiAciliyor || secilenCevap != null) return;

    setState(() {
      ipucuReklamiAciliyor = true;
    });

    final shown = AdsManager.showRewarded(
      onReward: () {
        if (!mounted) return;
        setState(() {
          ipucuGoster = true;
        });
      },
      onClosed: () {
        if (!mounted) return;
        setState(() {
          ipucuReklamiAciliyor = false;
        });
      },
    );

    if (!shown) {
      AdsManager.preloadRewarded();

      setState(() {
        ipucuReklamiAciliyor = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("İpucu reklamı hazırlanıyor, birkaç saniye sonra tekrar dene."),
        ),
      );
    }
  }

  Widget secenekTile(String harf, String metin) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: RadioListTile<String>(
        value: harf,
        groupValue: secilenCevap,
        activeColor: const Color(0xFF6A1B9A),
        contentPadding: const EdgeInsets.symmetric(horizontal: 6),
        title: Text(
          "$harf) $metin",
          style: TextStyle(
            color: renk(harf),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        onChanged: (value) {
          setState(() {
            secilenCevap = value;
          });
        },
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
            image: AssetImage('assets/images/bg_soru.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 20,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Spacer(),
                          // EKLENEN PAYLAŞ BUTONU
                          Container(
                            margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF6A1B9A),
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: IconButton(
                              onPressed: () {
                                Share.share(
                                    "Tarih Bilgini Sına! 🏛️\n\nSoru: ${soru.soruMetni}\n\nSence cevap hangisi? Öğrenmek için 'Tarihte Bugün Neler Var?' uygulamasını incele!");
                              },
                              icon: const Icon(
                                Icons.ios_share_rounded,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF6A1B9A),
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const OtherAppsScreen(),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.menu_book_rounded,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(maxWidth: 500),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.96),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.12),
                              blurRadius: 18,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE9DDF5),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: const Text(
                                "Tarih Sorusu",
                                style: TextStyle(
                                  color: Color(0xFF6A1B9A),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              soru.soruMetni,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E1E1E),
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Container(
                              height: 1,
                              color: Colors.black12,
                            ),
                            const SizedBox(height: 16),
                            ...soru.secenekler.entries.map(
                                  (entry) => secenekTile(entry.key, entry.value),
                            ),
                            const SizedBox(height: 8),
                            if (ipucuGoster && secilenCevap == null)
                              Container(
                                width: double.infinity,
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFF8E1),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: const Color(0xFFFFE082),
                                  ),
                                ),
                                child: Text(
                                  "💡 İpucu: ${soru.ipucu}",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF5D4037),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            if (secilenCevap == null)
                              SizedBox(
                                width: 150,
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: ipucuReklamiAciliyor ? null : ipucuIste,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF5B46A8),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: Text(
                                    ipucuReklamiAciliyor ? "Yükleniyor..." : "İpucu Al",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            if (secilenCevap != null) ...[
                              const SizedBox(height: 8),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF1F3F4),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Text(
                                  "📌 Açıklama: ${soru.aciklama}",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF333333),
                                    height: 1.4,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  onPressed: widget.onBasla,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF6A1B9A),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                  child: const Text(
                                    "Tarihte Bugüne Başla",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ]
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}