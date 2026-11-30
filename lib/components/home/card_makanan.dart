import 'package:flutter/material.dart';
import 'package:hilmanelfarabi_13/models/makanan_model.dart';
import 'package:hilmanelfarabi_13/components/bayar/format_rupiah.dart';

class CardMakanan extends StatelessWidget {
  final MakananModel makanan;
  final int jumlah;
  final VoidCallback onTap;
  final VoidCallback onTambahQty;
  final VoidCallback onKurang;
  final VoidCallback onMasukKeranjang;

  const CardMakanan({
    super.key,
    required this.makanan,
    required this.jumlah,
    required this.onTap,
    required this.onTambahQty,
    required this.onKurang,
    required this.onMasukKeranjang,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.grey.shade100,
                  image: makanan.imageUrl == ''
                      ? null
                      : DecorationImage(
                          image: NetworkImage(makanan.imageUrl),
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      makanan.namaMakanan,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      rupiah(makanan.hargaMakanan),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        OutlinedButton(onPressed: onKurang, child: Text('-')),
                        Container(
                          width: 40,
                          alignment: Alignment.center,
                          child: Text(
                            jumlah.toString(),
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                        OutlinedButton(
                          onPressed: onTambahQty,
                          child: Text('+'),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: onMasukKeranjang,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color.fromARGB(
                                255,
                                242,
                                196,
                                106,
                              ),
                            ),
                            child: Text(
                              'Tambah',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
