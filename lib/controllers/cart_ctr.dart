import 'package:get/get.dart';
import 'package:hilmanelfarabi_13/models/cart_model.dart';

class CartCtr extends GetxController {
  final RxList<CartItem> items = <CartItem>[].obs;

  void tambahItem(CartItem item) {
    int index = -1;
    for (int i = 0; i < items.length; i++) {
      if (items[i].nama == item.nama) {
        index = i;
      }
    }

    if (index >= 0) {
      items[index].jumlah = items[index].jumlah + item.jumlah;
      items.refresh();
    } else {
      items.add(item);
    }
  }

  void tambahQty(int index) {
    items[index].jumlah = items[index].jumlah + 1;
    items.refresh();
  }

  void kurangQty(int index) {
    if (items[index].jumlah > 1) {
      items[index].jumlah = items[index].jumlah - 1;
      items.refresh();
    }
  }

  void hapusItem(int index) {
    items.removeAt(index);
  }

  void kosongkan() {
    items.clear();
  }

  int get totalBarang {
    int total = 0;
    for (int i = 0; i < items.length; i++) {
      total = total + items[i].jumlah;
    }
    return total;
  }

  double get subtotal {
    double total = 0;
    for (int i = 0; i < items.length; i++) {
      total = total + items[i].total;
    }
    return total;
  }
}
