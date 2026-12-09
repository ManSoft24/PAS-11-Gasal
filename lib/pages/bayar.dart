import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hilmanelfarabi_13/controllers/bayar_ctr.dart';
import 'package:hilmanelfarabi_13/controllers/cart_ctr.dart';
import 'package:hilmanelfarabi_13/components/bayar/button_bayar.dart';
import 'package:hilmanelfarabi_13/components/bayar/card_pesanan.dart';
import 'package:hilmanelfarabi_13/components/bayar/format_rupiah.dart';

class Bayar extends StatelessWidget {
  Bayar({super.key});
  final cart = Get.put(CartCtr());
  final byrctr = Get.put(BayarCtr());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      double subtotal = cart.subtotal;
      double pajak = byrctr.hitungHargaPajak(subtotal);
      double diskon = byrctr.hitungDiskon(subtotal);
      double totalHarga = subtotal + pajak - diskon;

      return Scaffold(
        backgroundColor: Color(0xFFFAFAFA),
        appBar: AppBar(
          title: Text('Pembayaran'),
          backgroundColor: Colors.white,
          elevation: 0,
          foregroundColor: Color(0xFF1F2937),
        ),
        body: cart.items.isEmpty
            ? Center(child: Text('Belum ada pesanan'))
            : SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CardPesanan(
                      items: cart.items,
                      subtotal: subtotal,
                      pajak: pajak,
                      diskon: diskon,
                      labelDiskon: byrctr.labelDiskon(subtotal),
                    ),
                    SizedBox(height: 16),
                    ButtonBayar(
                      label: 'Bayar ' + rupiah(totalHarga),
                      onPressedButton: () {
                        cart.kosongkan();
                        Get.snackbar("Berhasil", "Pembayaran berhasil!");
                        Get.back();
                      },
                    ),
                  ],
                ),
              ),
      );
    });
  }
}
