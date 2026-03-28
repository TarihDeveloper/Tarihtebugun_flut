import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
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
    return Container(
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

              return ListView(
                padding: const EdgeInsets.all(12),
                children: [
                  _baslikRozeti(),
                  const SizedBox(height: 10),
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    color: Colors.white.withOpacity(0.9),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        dogumlar.map((e) => "- ${e.metin}").join("\n\n"),
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.4,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ],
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