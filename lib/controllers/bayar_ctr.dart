import 'package:get/get.dart';

class BayarCtr extends GetxController {
  double hitungSubtotal(double harga, int jumlah) {
    return harga * jumlah;
  }

  double hitungHargaPajak(double harga) {
    return harga * 0.05;
  }

  double hitungHargaTotal(double subtotal, double pajak) {
    return subtotal + pajak;
  }

  double hitungDiskonPersen(double subtotal) {
    if (subtotal >= 100000 && subtotal <= 250000) {
      return 0.10;
    }
    if (subtotal > 250000 && subtotal <= 500000) {
      return 0.15;
    }
    if (subtotal > 500000 && subtotal <= 1000000) {
      return 0.16;
    }
    if (subtotal > 1000000) {
      return 0.18;
    }
    return 0;
  }

  double hitungDiskon(double subtotal) {
    return subtotal * hitungDiskonPersen(subtotal);
  }

  String labelDiskon(double subtotal) {
    double persen = hitungDiskonPersen(subtotal) * 100;
    return 'Diskon (' + persen.toStringAsFixed(0) + '%)';
  }
}
