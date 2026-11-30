import 'package:flutter/material.dart';

import 'row_harga.dart';
import 'format_rupiah.dart';

class CardPesanan extends StatelessWidget {
  final String nama;
  final String imageUrl;
  final int jumlah;
  final double hargaSatuan;
  final double hargaAsli;
  final double subtotal;
  final double pajak;
  final double promosi;
  final String namaPromo;

  const CardPesanan({
    super.key,
    required this.nama,
    required this.imageUrl,
    required this.jumlah,
    required this.hargaSatuan,
    required this.subtotal,
    required this.pajak,
    this.hargaAsli = 0,
    this.promosi = 0,
    this.namaPromo = '',
  });

  @override
  Widget build(BuildContext context) {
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
              'Jumlah pemesanan: ' + jumlah.toString()+'x',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            SizedBox(height: 14),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: Colors.grey.shade100,
                    image: imageUrl == ''
                        ? null
                        : DecorationImage(
                            image: NetworkImage(imageUrl),
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(nama, style: TextStyle(fontSize: 13)),
                      SizedBox(height: 6),
                      Text(
                        'x' + jumlah.toString(),
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      rupiah(hargaSatuan),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (hargaAsli > 0) ...[
                      SizedBox(height: 4),
                      Text(
                        rupiah(hargaAsli),
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
            SizedBox(height: 16),

            RowHarga(label: 'Harga pesanan', harga: subtotal),
            RowHarga(label: 'Pajak (5%)', harga: pajak),
            if (promosi > 0)
              RowHarga(
                label: 'Promosi',
                harga: -promosi,
                hijau: true,
                detail: namaPromo,
              ),
            Divider(height: 1),
            SizedBox(height: 12),
            RowHarga(
              label: 'Harga total',
              harga: subtotal + pajak - promosi,
              tebal: true,
            ),
          ],
        ),
      ),
    );
  }
}
