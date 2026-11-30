import 'package:get/get.dart';

class DetailMakananController extends GetxController {
  late String namaMakanan;
  late double hargaMakanan;
  late String deskripsiMakanan;
  late String imageUrl;
  late int jumlah;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;

    namaMakanan = arguments['nama'];
    hargaMakanan = arguments['harga'];
    imageUrl = arguments['image'];
    jumlah = (arguments['jumlah'] as num?)?.toInt() ?? 0;
  }

  
}
