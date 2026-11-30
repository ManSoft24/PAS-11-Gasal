import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hilmanelfarabi_13/controllers/cart_ctr.dart';
import 'package:hilmanelfarabi_13/routes.dart';
import 'package:hilmanelfarabi_13/components/bayar/format_rupiah.dart';
import 'package:hilmanelfarabi_13/components/bayar/button_bayar.dart';

class CartPages extends StatelessWidget {
  CartPages({super.key});
  final cart = Get.put(CartCtr());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text('Keranjang'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Color(0xFF1F2937),
      ),
      body: Obx(() {
        if (cart.items.isEmpty) {
          return Center(child: Text('Keranjang masih kosong'));
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: cart.items.length,
                itemBuilder: (context, index) {
                  final item = cart.items[index];

                  return Card(
                    elevation: 3,
                    margin: EdgeInsets.only(bottom: 10),
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.grey.shade100,
                              image: item.imageUrl == ''
                                  ? null
                                  : DecorationImage(
                                      image: NetworkImage(item.imageUrl),
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.nama, style: TextStyle(fontSize: 14)),
                                SizedBox(height: 4),
                                Text(
                                  rupiah(item.harga),
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Row(
                                  children: [
                                    OutlinedButton(
                                      onPressed: () {
                                        cart.kurangQty(index);
                                      },
                                      child: Text('-'),
                                    ),
                                    Container(
                                      width: 36,
                                      alignment: Alignment.center,
                                      child: Text(item.jumlah.toString()),
                                    ),
                                    OutlinedButton(
                                      onPressed: () {
                                        cart.tambahQty(index);
                                      },
                                      child: Text('+'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              cart.hapusItem(index);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: Text('Subtotal')),
                      Text(
                        rupiah(cart.subtotal),
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  ButtonBayar(
                    label: 'Checkout',
                    onPressedButton: () {
                      Get.toNamed(Routes.bayar);
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
