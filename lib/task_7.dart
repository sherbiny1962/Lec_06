
// Task 7:
class Product {
  String? name;
  double? price;
  int? quantity;
  String? category;
  Product({
    required String this.name,
    required double this.price,
    required int this.quantity,
    String this.category = 'General',
  });

  void printInfo() {
    print('name : $name, price : $price, quantity : $quantity, category : $category');
  }
}
// -------------------------------------------------------------------
