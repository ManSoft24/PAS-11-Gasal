import 'package:flutter/material.dart';
import 'package:hilmanelfarabi_13/models/makanan_model.dart';
import 'package:hilmanelfarabi_13/components/bayar/format_rupiah.dart';

class CardMakanan extends StatelessWidget {
  final MakananModel makanan;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  const CardMakanan({
    super.key,
    required this.makanan,
    required this.onTap,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Row(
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
                        fontSize: 15,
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
                    SizedBox(height: 10),
                    Text(
                      rupiah(makanan.hargaMakanan),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10),
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: onAdd,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Icon(Icons.add, size: 18, color: Color(0xFF1F2937)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
