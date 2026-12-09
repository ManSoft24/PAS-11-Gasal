class CartItem {
  String nama;
  double harga;
  String imageUrl;
  int jumlah;

  CartItem({
    required this.nama,
    required this.harga,
    required this.imageUrl,
    this.jumlah = 1,
  });

  double get total {
    return harga * jumlah;
  }
}
