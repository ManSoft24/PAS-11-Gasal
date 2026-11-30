import 'package:flutter/material.dart';

import 'row_harga.dart';
import 'item_pesanan.dart';

import 'package:hilmanelfarabi_13/models/cart_model.dart';

class CardPesanan extends StatelessWidget {
  final List<CartItem> items;
  final double subtotal;
  final double pajak;
  final double diskon;
  final String labelDiskon;

  const CardPesanan({
    super.key,
    required this.items,
    required this.subtotal,
    required this.pajak,
    required this.diskon,
    required this.labelDiskon,
  });

  @override
  Widget build(BuildContext context) {
    int totalBarang = 0;
    for (int i = 0; i < items.length; i++) {
      totalBarang = totalBarang + items[i].jumlah;
    }

    return Card(
      elevation: 5,
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Detail Pesanan',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 5),
            Text(
              'Jumlah pemesanan: ' + totalBarang.toString(),
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            SizedBox(height: 14),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return ItemPesanan(
                  nama: item.nama,
                  imageUrl: item.imageUrl,
                  jumlah: item.jumlah,
                  hargaSatuan: item.harga,
                );
              },
            ),

            SizedBox(height: 4),
            RowHarga(label: 'Harga pesanan', harga: subtotal),
            RowHarga(label: 'Pajak (5%)', harga: pajak),
            if (diskon > 0)
              RowHarga(label: labelDiskon, harga: -diskon, hijau: true),
            Divider(height: 1),
            SizedBox(height: 12),
            RowHarga(
              label: 'Harga total',
              harga: subtotal + pajak - diskon,
              tebal: true,
            ),
          ],
        ),
      ),
    );
  }
}
