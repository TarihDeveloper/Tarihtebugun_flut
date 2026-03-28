class Soru {
  final String soruMetni;
  final Map<String, String> secenekler;
  final String dogruCevap;
  final String aciklama;
  final String ipucu;

  Soru({
    required this.soruMetni,
    required this.secenekler,
    required this.dogruCevap,
    required this.aciklama,
    required this.ipucu,
  });
}