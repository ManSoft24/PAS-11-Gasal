import 'package:flutter/material.dart';
import 'package:hilmanelfarabi_13/controllers/home_ctr.dart';
import 'package:hilmanelfarabi_13/controllers/cart_ctr.dart';
import 'package:hilmanelfarabi_13/components/home/card_makanan.dart';
import 'package:hilmanelfarabi_13/components/home/tambah_item_sheet.dart';
import 'package:hilmanelfarabi_13/routes.dart';
import 'package:get/get.dart';

class Home extends StatelessWidget {
  Home({super.key});
  final controller = Get.put(HomeCtr());
  final cart = Get.put(CartCtr());

  void _bukaSheet(BuildContext context, int index) {
    final makanan = controller.ListMakanan[index];
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => TambahItemSheet(makanan: makanan),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('Katalog Makanan'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Color(0xFF1F2937),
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
      body: Container(
        margin: EdgeInsets.all(12),
        child: ListView.builder(
          itemCount: controller.ListMakanan.length,
          itemBuilder: (context, index) {
            final makanan = controller.ListMakanan[index];
            return CardMakanan(
              makanan: makanan,
              onTap: () => _bukaSheet(context, index),
              onAdd: () => _bukaSheet(context, index),
            );
          },
        ),
      ),
    );
  }
}
