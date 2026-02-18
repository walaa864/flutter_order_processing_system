void main() {
  Validation order1 = Validation('fridge', 4000, 3, false);
  order1.order();
}

class Validation {
  String? product;
  double? price;
  int? count;
  bool? isSpecial;
  double balance = 100000;
  int shipping = 30;
  double? discount;
  double? total;
  Validation(this.product, this.price, this.count, this.isSpecial);
  double subTotal() {
    return price! * count!;
  }

  double ifSpecial() {
    if (isSpecial! && subTotal() >= 3000) {
      discount = subTotal() * 0.1;
      double total = subTotal() - discount!;
      return total;
    } else {
      return subTotal();
    }
  }

  int delivery() {
    if ((isSpecial! && subTotal() < 3000) ||
        (isSpecial == false && subTotal() > 4000)) {
      shipping = 0;
      return shipping;
    } else {
      return shipping;
    }
  }

  void order() {
    if (balance >= ifSpecial() + delivery() && count! < 10 && count! > 0) {
      print('Order is accepted');
      balance = balance - (ifSpecial() + delivery());
      print("the money of order is ${subTotal()}");
      print('the shipping is${delivery()}');
      print("the total of order is ${ifSpecial()}");
      print("the balance is $balance");
    } else {
      print("order is not accepted");
    }
  }
}
