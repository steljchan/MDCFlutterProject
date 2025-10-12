enum Category { NCTU, NCT127, NCTDREAM, all }

class Product {
  const Product({
    required this.category,
    required this.id,
    required this.name,
    required this.price,
    required this.assetName,
    this.assetPackage,
  });

  final Category category;
  final int id;
  final String name;
  final int price;
  final String assetName;
  final String? assetPackage;
}
