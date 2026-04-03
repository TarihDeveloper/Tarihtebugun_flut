import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:share_plus/share_plus.dart';
import '../data/repositories/tarih_repository.dart';
import '../data/ads_manager.dart';
import '../models/dogum.dart';

class DogumlarScreen extends StatefulWidget {
  final int gun;
  final int ay;

  const DogumlarScreen({
    super.key,
    required this.gun,
    required this.ay,
  });

  @override
  State<DogumlarScreen> createState() => _DogumlarScreenState();
}

class _DogumlarScreenState extends State<DogumlarScreen> {
  final TarihRepository repository = TarihRepository();

  BannerAd? _bannerAd;
  bool _isBannerReady = false;

  @override
  void initState() {
    super.initState();
    _bannerAd = AdsManager.createBannerAd(
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (!mounted) return;
          setState(() {
            _isBannerReady = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          _bannerAd = null;
          _isBannerReady = false;
        },
      ),
    );
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  Widget _baslikRozeti() {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.88),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: const Text(
          "Doğumlar",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF6A1B9A),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: FutureBuilder<List<Dogum>>(
            future: repository.getDogumlarByTarih(widget.gun, widget.ay),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text("Hata: ${snapshot.error}"));
              }

              final dogumlar = snapshot.data ?? [];

              if (dogumlar.isEmpty) {
                return const Center(
                  child: Text("Bu tarihte doğum bilgisi bulunamadı."),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: dogumlar.length + 1,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return _baslikRozeti();
                  }

                  final dogum = dogumlar[index - 1];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    color: Colors.white.withOpacity(0.95),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              dogum.metin,
                              style: const TextStyle(
                                fontSize: 16,
                                height: 1.4,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(Icons.ios_share_rounded, color: Color(0xFF6A1B9A), size: 22),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: () {
                              Share.share("Tarihte Bugün Doğanlar 👶\n\n${dogum.metin}\n\nMazi Manşet Uygulamasından gönderildi.");
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        if (_isBannerReady && _bannerAd != null)
          SizedBox(
            width: _bannerAd!.size.width.toDouble(),
            height: _bannerAd!.size.height.toDouble(),
            child: AdWidget(ad: _bannerAd!),
          ),
      ],
    );
  }
}