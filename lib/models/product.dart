// เก็บข้อมูลชนิดสินค้า
enum ProductType {
  iphone(label: "iPhone"),
  ipad(label: "iPad"),
  watch(label: "Apple Watch"),
  airpods(label: "AirPods"),
  macbook(label: "MacBook");

  final String label;
  const ProductType({required this.label});
}

// เก็บข้อมูลรูปภาพสินค้า
enum ProductPic {
  iphone17promax(nameproduct: "iPhone 17 Pro Max", image: "assets/images/iPhone17Promax.png"),
  iphone15pro(nameproduct: "iPhone 15 Pro", image: "assets/images/iphone15pro.png"),
  iphone15(nameproduct: "iPhone 15", image: "assets/images/iphone15.png"),
  ipadpro(nameproduct: "iPad Pro M4", image: "assets/images/iPadProM4.png"),
  macbookair(nameproduct: "MacBook Air M3", image: "assets/images/macbookair.png");

  final String nameproduct;
  final String image;
  const ProductPic({required this.nameproduct, required this.image});
}

// คลาสสินค้า
class Product {
  final String name;         // ชื่อสินค้า
  final String detail;       // รายละเอียดสินค้า
  final int price;           // ราคา
  final ProductType type;    // ประเภท
  final ProductPic productPic; // รูปสินค้า

  Product({
    required this.name,
    required this.detail,
    required this.price,
    required this.type,
    required this.productPic,
  });
}

// เก็บข้อมูลสินค้าเริ่มต้น (5 รายการ)
List<Product> emp = [
  Product(
    name: "iPhone 17 Pro Max",
    detail: "จอ 6.9 นิ้ว, ชิป A19 Pro, บอดี้ไทเทเนียม",
    price: 59900,
    type: ProductType.iphone,
    productPic: ProductPic.iphone17promax,
  ),
  Product(
    name: "iPhone 15 Pro",
    detail: "จอ 6.1 นิ้ว, ชิป A17 Pro",
    price: 41900,
    type: ProductType.iphone,
    productPic: ProductPic.iphone15pro,
  ),
  Product(
    name: "iPhone 15",
    detail: "จอ 6.1 นิ้ว, ชิป A16 Bionic",
    price: 32900,
    type: ProductType.iphone,
    productPic: ProductPic.iphone15,
  ),
  Product(
    name: "iPad Pro M4",
    detail: "ชิป Apple M4, จอ Liquid Retina XDR",
    price: 45900,
    type: ProductType.ipad,
    productPic: ProductPic.ipadpro,
  ),
  Product(
    name: "MacBook Air M3",
    detail: "จอ 13 นิ้ว, ชิป M3",
    price: 42900,
    type: ProductType.macbook,
    productPic: ProductPic.macbookair,
  ),
];
