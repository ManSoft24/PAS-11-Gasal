import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hilmanelfarabi_13/controllers/bayar_ctr.dart';
import 'package:hilmanelfarabi_13/controllers/detail_ctr.dart';
import 'package:hilmanelfarabi_13/components/bayar/button_bayar.dart';
import 'package:hilmanelfarabi_13/components/bayar/card_pesanan.dart';
import 'package:hilmanelfarabi_13/components/bayar/format_rupiah.dart';
import 'package:http/http.dart';

class Bayar extends StatelessWidget {
  Bayar({super.key});
  final controller = Get.put(DetailMakananController());
  final byrctr = Get.put(BayarCtr());

  @override
  Widget build(BuildContext context) {
    final arguments = Get.arguments;
    final int jumlah = arguments is Map
        ? (arguments['jumlah'] as num?)?.toInt() ?? controller.jumlah
        : controller.jumlah;

    double subtotal = byrctr.hitungSubtotal(controller.hargaMakanan, jumlah);
    double pajak = byrctr.hitungHargaPajak(subtotal);
    double totalHarga = byrctr.hitungHargaTotal(subtotal, pajak);

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: const Text('Pembayaran'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: const Color(0xFF1F2937),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CardPesanan(
              nama: controller.namaMakanan,
              imageUrl: controller.imageUrl,
              jumlah: jumlah,
              hargaSatuan: controller.hargaMakanan,
              subtotal: subtotal,
              pajak: pajak,
              promosi: 0,
            ),
            const SizedBox(height: 16),
            ButtonBayar(
              label: 'Bayar ' + rupiah(totalHarga),
              onPressedButton: () {},
            ),
          ],
        ),
      ),
    );
  }
}
