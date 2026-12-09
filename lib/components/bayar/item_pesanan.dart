import 'package:flutter/material.dart';
import 'package:hilmanelfarabi_13/components/bayar/format_rupiah.dart';

class ItemPesanan extends StatelessWidget {
  final String nama;
  final String imageUrl;
  final int jumlah;
  final double hargaSatuan;

  const ItemPesanan({
    super.key,
    required this.nama,
    required this.imageUrl,
    required this.jumlah,
    required this.hargaSatuan,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Row(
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
          Text(
            rupiah(hargaSatuan * jumlah),
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
