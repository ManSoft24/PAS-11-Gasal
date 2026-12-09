import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:hilmanelfarabi_13/models/makanan_model.dart';
import 'package:hilmanelfarabi_13/models/cart_model.dart';
import 'package:hilmanelfarabi_13/controllers/cart_ctr.dart';
import 'package:hilmanelfarabi_13/components/bayar/format_rupiah.dart';

class TambahItemSheet extends StatelessWidget {
  final MakananModel makanan;
  final RxInt jumlah = 1.obs;

  TambahItemSheet({super.key, required this.makanan});

  @override
  Widget build(BuildContext context) {
    final cart = Get.put(CartCtr());

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.grey.shade100,
                  image: makanan.imageUrl == ''
                      ? null
                      : DecorationImage(
                          image: NetworkImage(makanan.imageUrl),
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      makanan.namaMakanan,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      rupiah(makanan.hargaMakanan),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      makanan.deskripsiMakanan,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Jumlah',
                style: TextStyle(fontSize: 14, color: Color(0xFF1F2937)),
              ),
              Obx(
                () => Row(
                  children: [
                    InkWell(
                      onTap: () {
                        if (jumlah.value > 1) {
                          jumlah.value = jumlah.value - 1;
                        }
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Icon(Icons.remove, size: 16),
                      ),
                    ),
                    Container(
                      width: 48,
                      alignment: Alignment.center,
                      child: Text(
                        jumlah.value.toString(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        jumlah.value = jumlah.value + 1;
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Icon(Icons.add, size: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 20),

          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total harga',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                Text(
                  rupiah(makanan.hargaMakanan * jumlah.value),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                cart.tambahItem(
                  CartItem(
                    nama: makanan.namaMakanan,
                    harga: makanan.hargaMakanan,
                    imageUrl: makanan.imageUrl,
                    jumlah: jumlah.value,
                  ),
                );

                String pesan =
                    makanan.namaMakanan + ' x' + jumlah.value.toString();
                Navigator.pop(context);

                SchedulerBinding.instance.addPostFrameCallback((_) {
                  Get.snackbar('Masuk Keranjang', pesan);
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 242, 196, 106),
                minimumSize: Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Tambah ke Keranjang',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
