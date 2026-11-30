import 'package:flutter/material.dart';

import 'format_rupiah.dart';

class RowHarga extends StatelessWidget {
  final String label;
  final double harga;
  final bool hijau;
  final bool tebal;
  final String detail;

  const RowHarga({
    super.key,
    required this.label,
    required this.harga,
    this.hijau = false,
    this.tebal = false,
    this.detail = '',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: tebal ? 14 : 12,
                    fontWeight: tebal ? FontWeight.w700 : FontWeight.normal,
                    color: tebal ? Colors.black87 : Colors.grey,
                  ),
                ),
              ),
              Text(
                rupiah(harga),
                style: TextStyle(
                  fontSize: tebal ? 14 : 12,
                  fontWeight: FontWeight.w700,
                  color: hijau ? Colors.green : Colors.black87,
                ),
              ),
            ],
          ),
          if (detail != '')
            Container(
              margin: const EdgeInsets.only(top: 6),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      detail,
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ),
                  Text(
                    rupiah(harga),
                    style: TextStyle(fontSize: 11, color: Colors.green),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
