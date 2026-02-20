void main() {
  OrderProcessor order1 = OrderProcessor('fridge', 4000, 3, false);
  order1.order();
}

class OrderProcessor {
  final String product;
  final double price;
  final int count;
  final bool isSpecial;
  double balance = 100000;
  static const int shipping = 30;

  OrderProcessor(this.product, this.price, this.count, this.isSpecial);
  double subTotal() {
    return price * count;
  }

  double ifSpecial() {
    if (isSpecial && subTotal() >= 3000) {
      double discount = subTotal() * 0.1;
      double total = subTotal() - discount;
      return total;
    } else {
      return subTotal();
    }
  }

  int delivery() {
    if ((isSpecial && subTotal() < 3000) ||
        (isSpecial == false && subTotal() > 4000)) {
      return 0;
    } else {
      return shipping;
    }
  }

  void order() {
    double fTotal = ifSpecial();
    int shipppingCost = delivery();
    double sTotal = subTotal();
    if (balance >= fTotal + shipppingCost && count < 10 && count > 0) {
      print('Order is accepted');
      balance = balance - (fTotal + shipppingCost);
      print("the money of order is $sTotal");
      print('the shipping is$shipppingCost');
      print("the total of order is $fTotal");
      print("the balance is $balance");
    } else {
      print("order is not accepted");
    }
  }
}
