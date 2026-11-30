import 'package:flutter/material.dart';
import 'package:hilmanelfarabi_13/controllers/home_ctr.dart';
import 'package:hilmanelfarabi_13/controllers/cart_ctr.dart';
import 'package:hilmanelfarabi_13/models/cart_model.dart';
import 'package:hilmanelfarabi_13/components/home/card_makanan.dart';
import 'package:hilmanelfarabi_13/routes.dart';
import 'package:get/get.dart';

class Home extends StatelessWidget {
  Home({super.key});
  final controller = Get.put(HomeCtr());
  final cart = Get.put(CartCtr());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        actions: [
          Obx(
            () => Stack(
              children: [
                IconButton(
                  icon: Icon(Icons.shopping_cart),
                  onPressed: () {
                    Get.toNamed(Routes.cart_pages);
                  },
                ),
                if (cart.totalBarang > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      padding: EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        cart.totalBarang.toString(),
                        style: TextStyle(color: Colors.white, fontSize: 10),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: Obx(
        () => Container(
          margin: EdgeInsets.all(5),
          child: ListView.builder(
            itemCount: controller.ListMakanan.length,
            itemBuilder: (context, index) {
              final makanan = controller.ListMakanan[index];
              return Obx(
                () => CardMakanan(
                  makanan: makanan,
                  jumlah: controller.jumlahList[index],
                  onTap: () {
                    Get.toNamed(
                      Routes.detail_pembayaran,
                      arguments: {
                        'nama': makanan.namaMakanan,
                        'harga': makanan.hargaMakanan,
                        'image': makanan.imageUrl,
                        'jumlah': 1,
                      },
                    );
                  },
                  onTambahQty: () {
                    controller.tambahJumlah(index);
                  },
                  onKurang: () {
                    controller.kurangJumlah(index);
                  },
                  onMasukKeranjang: () {
                    cart.tambahItem(
                      CartItem(
                        nama: makanan.namaMakanan,
                        harga: makanan.hargaMakanan,
                        imageUrl: makanan.imageUrl,
                        jumlah: controller.jumlahList[index],
                      ),
                    );
                    Get.snackbar(
                      "Masuk Keranjang",
                      makanan.namaMakanan +
                          " x" +
                          controller.jumlahList[index].toString(),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
