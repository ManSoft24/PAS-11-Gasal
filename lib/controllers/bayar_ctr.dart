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
}
