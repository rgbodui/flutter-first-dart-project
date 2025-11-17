// ignore_for_file: public_member_api_docs, sort_constructors_first
class Product<T extends num> implements Comparable {
  String productName;
  int productQty;
  T productPrice;

  Product({
    required this.productName,
    required this.productQty,
    required this.productPrice,
  });

  factory Product.noQty(String name, T price) {
    return Product(productName: name, productQty: 0, productPrice: price);
  }

  Product.noQty2(String name, T price)
    : this(productName: name, productPrice: price, productQty: 0);

  static Product noQty3<T extends num>(String name, T price) =>
      Product(productName: name, productPrice: price, productQty: 0);

  num totalRevenue() => productPrice * productQty;

  @override
  int compareTo(other) {
    return (productPrice.compareTo(other.productPrice));
  }

  @override
  String toString() => 'Product(productName: $productName, productQty: $productQty, productPrice: $productPrice)';
}
