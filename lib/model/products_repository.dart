import 'product.dart';

class ProductsRepository {
  static const List<Product> allProducts = <Product>[
    // 🟢 NCT 127
    Product(
      category: Category.NCT127,
      id: 0,
      name: "NCT 127 – Gimme Gimme",
      price: 290000,
      assetName: "asset/nct127/💚NCT 127 'gimme gimme'💚.jpg",
    ),
    Product(
      category: Category.NCT127,
      id: 1,
      name: "NCT 127 – Ay-Yo The 4th Album Repackage",
      price: 300000,
      assetName: "asset/nct127/Ay-Yo - The 4th Album Repackage #NCT 127.jpg",
    ),
    Product(
      category: Category.NCT127,
      id: 2,
      name: "NCT 127 – Neo Zone",
      price: 280000,
      assetName: "asset/nct127/NCT #127 Neo Zone.jpg",
    ),
    Product(
      category: Category.NCT127,
      id: 3,
      name: "NCT 127 – TOUCH",
      price: 270000,
      assetName: "asset/nct127/NCT 127 - TOUCH.jpg",
    ),
    Product(
      category: Category.NCT127,
      id: 4,
      name: "NCT 127 – Sticker Album",
      price: 310000,
      assetName:
          "asset/nct127/NCT 127_ Sticker Album #nct127 #nct #taeyong #taeil #yuta #johnny #doyoung #mark #haechan #jungwoo #jaehyun.jpg",
    ),
    Product(
      category: Category.NCT127,
      id: 5,
      name: "NCT 127 – Long Flight",
      price: 250000,
      assetName: "asset/nct127/Long Flight.jpg",
    ),

    // 🔵 NCT U
    Product(
      category: Category.NCTU,
      id: 6,
      name: "NCT U – Baby Don’t Stop",
      price: 240000,
      assetName: "asset/nctu/NCT U - Baby Don't Stop.jpg",
    ),
    Product(
      category: Category.NCTU,
      id: 7,
      name: "NCT U – The 7th Sense",
      price: 230000,
      assetName: "asset/nctu/NCT U The 7th Sense Album Cover.jpg",
    ),
    Product(
      category: Category.NCTU,
      id: 8,
      name: "NCT – 2020 Resonance",
      price: 260000,
      assetName: "asset/nctu/NCT 2020 RESONANCE.jpg",
    ),

    // 🟣 NCT DREAM
    Product(
      category: Category.NCTDREAM,
      id: 9,
      name: "NCT DREAM – Hot Sauce",
      price: 270000,
      assetName:
          "asset/nctdream/#NCTDREAM #맛_HotSauce_#NCTDREAM_맛_HotSauce.jpg",
    ),
    Product(
      category: Category.NCTDREAM,
      id: 10,
      name: "NCT DREAM – Glitch Mode",
      price: 280000,
      assetName: "asset/nctdream/NCT DREAM The 2nd Album 【Glitch Mode】.jpg",
    ),
    Product(
      category: Category.NCTDREAM,
      id: 11,
      name: "NCT DREAM – Hello Future",
      price: 275000,
      assetName: "asset/nctdream/Hello Future cover.jpg",
    ),
    Product(
      category: Category.NCTDREAM,
      id: 12,
      name: "NCT DREAM – Broken Melodies (The 3rd Album)",
      price: 300000,
      assetName: "asset/nctdream/‘Broken Melodies’ NCT DREAM The 3rd Album.jpg",
    ),
    Product(
      category: Category.NCTDREAM,
      id: 13,
      name: "NCT DREAM – Moonlight",
      price: 250000,
      assetName: "asset/nctdream/Moonlight - NCT DREAM.jpg",
    ),
  ];

  static List<Product> loadProducts(Category category) {
    if (category == Category.all) {
      return allProducts;
    } else {
      return allProducts.where((Product p) => p.category == category).toList();
    }
  }
}
