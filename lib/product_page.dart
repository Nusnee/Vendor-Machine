import 'package:flutter/material.dart';
import 'cart_page.dart';
// Make sure the CartPage class is defined in cart_page.dart and is exported properly.

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  _ProductsPageState createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  Map<String, List<Map<String, dynamic>>> categorizedProducts = {
    'Face Care': [
      {"name": "ครีมกันแดด Mizumi", "price": 49, "image":"assets/images/mizumi_sunscreen.jpg" , "icon": Icons.wb_sunny},
      {"name": "มอยเจอร์ไรเซอร์ศรีจันทร์", "price": 39, "image": "assets/images/srichand_moisture.jpg", "icon": Icons.opacity},
      {"name": "สลีปปิ้งมาส์ก Banobagi สูตรคาเฟอีน", "price": 39, "image": "assets/images/Banobagi.jpg", "icon": Icons.bedtime},
      {"name": "ครีมบำรุงรอบดวงตา Luna Eyecream", "price": 49, "image": "assets/images/luna_eyecream.jpg", "icon": Icons.remove_red_eye},
      {"name": "เซรั่มวิตามินซี Garnier", "price": 29, "image": "assets/images/serum_garnier.jpg", "icon": Icons.brightness_5},
      {"name": "โทนเนอร์แพด Clair ", "price": 49, "image": "assets/images/clair_pad.jpg", "icon": Icons.brightness_low},
      {"name": "มาส์กชีท Baby Bright", "price": 20, "image": "assets/images/babybright_mask.jpg", "icon": Icons.face},
      {"name": "น้ำตบ Mille", "price": 59, "image": "assets/images/mille_essence.jpg", "icon": Icons.wb_sunny_outlined},
      {"name": "เซรั่ม Dragonblood", "price": 49, "image": "assets/images/dragonblood.jpg", "icon": Icons.nights_stay},

    ],
    'Cleansing ': [
      {"name": "เจลล้างหน้า Clearnose", "price": 59, "image": "assets/images/gel_cleanser.jpg", "icon": Icons.spa},
      {"name": "คลีนซิ่งวอเตอร์", "price": 79, "image": "assets/images/simple_water.jpg", "icon": Icons.water},
      {"name": "คลีนซิ่งออยล์", "price": 39, "image": "assets/images/cleansing_oil.jpg", "icon": Icons.local_drink},
      {"name": "สบู่ล้างหน้า Smooto", "price": 25, "image": "assets/images/smooto_soap.jpg", "icon": Icons.soap},
      {"name": "สครับขัดผิวหน้า", "price": 50, "image": "assets/images/face_scrub.jpg", "icon": Icons.cleaning_services},
      
    ],
    'Makeup & Lips': [
      {"name": "ลิปแคร์เภสัช", "price": 12, "image": "assets/images/lip_care.jpg", "icon": Icons.face},
      {"name": "ไพรเมอร์ Mille", "price": 59, "image": "assets/images/primer_mille.jpg", "icon": Icons.handshake},
      {"name": "คุชชั่น CHY เบอร์ 2", "price": 49, "image": "assets/images/cushion_chy.jpg", "icon": Icons.face},
      {"name": "ลิปกลอส charmiss", "price": 89, "image": "assets/images/gloss_charmiss.jpg", "icon": Icons.face},
      {"name": "ลิปทินท์จุฬาเฮิร์บ", "price": 45, "image": "assets/images/lip_tint.jpg", "icon": Icons.emoji_emotions},
      {"name": "ลิปแมทท์ ซิสต้า", "price": 39, "image": "assets/images/lip_matt.jpg", "icon": Icons.face},
      {"name": "มาสคาร่า sis2sis", "price": 49, "image": "assets/images/mascara.jpg", "icon": Icons.remove_red_eye},
      {"name": "อายแชโดว์ sis2sis", "price": 59, "image": "assets/images/eyeshadow.jpg", "icon": Icons.face},
    

    ],
    'Body & Hair': [
      {"name": "โลชั่นบำรุงผิวกาย", "price": 25, "image": "assets/images/vaseline_body.jpg", "icon": Icons.bubble_chart},
      {"name": "ครีมนวดผม", "price": 29, "image": "assets/images/treatment_bio.jpg", "icon": Icons.format_color_fill},
      {"name": "สครับผิวกาย Smooto", "price": 59, "image": "assets/images/body_scrub.jpg", "icon": Icons.grass},
      {"name": "ครีมกำจัดขน Veet", "price": 79, "image": "assets/images/veet.jpg", "icon": Icons.wb_sunny_outlined},
      {"name": "แชมพู Tresemme", "price": 189, "image": "assets/images/tresemme_shampoo.jpg", "icon": Icons.water_drop},
      {"name": "ครีมอาบน้ำ Dove", "price": 60, "image": "assets/images/dove_shower.jpg", "icon": Icons.bathtub},
      {"name": "Johnson Body oil", "price": 25, "image": "assets/images/body_oil.jpg", "icon": Icons.bubble_chart},
      {"name": "Tone up ผิวกาย", "price": 69, "image": "assets/images/toneup_body.jpg", "icon": Icons.bubble_chart},
      {"name": "ครีมบำรุงผม Go hair", "price": 49, "image": "assets/images/gohair.jpg", "icon": Icons.format_color_fill},

    ],
  };

  Map<String, dynamic> cart = {};

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: categorizedProducts.keys.length + 1, vsync: this); // +1 สำหรับ "ทั้งหมด"
  }

  void addToCart(String name, int price, String image) {
    setState(() {
      if (cart.containsKey(name)) {
        cart[name]['qty'] += 1;
      } else {
        cart[name] = {"price": price, "qty": 1, "image": image};
      }
    });
  }

  int get totalItems {
    return cart.values.fold<int>(0, (sum, item) => sum + item['qty'] as int);
  }

  List<Map<String, dynamic>> getAllProducts() {
    List<Map<String, dynamic>> all = [];
    categorizedProducts.values.forEach((list) => all.addAll(list));
    return all;
  }

  @override
  Widget build(BuildContext context) {
    List<String> tabs = ['ทั้งหมด', ...categorizedProducts.keys.toList()];

    return Scaffold(
      appBar: AppBar(
        title: Text("Skincare Vending Machine"),
        backgroundColor: Color(0xFFF06292),
        actions: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => CartPage(cart: cart)),
                  );
                },
              ),
              if (totalItems > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.white,
                    child: Text(
                      "$totalItems",
                      style: TextStyle(
                          fontSize: 12, color: Color(0xFFF06292)),
                    ),
                  ),
                ),
            ],
          )
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicator: BoxDecoration(
            color: Colors.pink[100],
            borderRadius: BorderRadius.circular(20),
          ),
          labelColor: Color(0xFFF06292),
          unselectedLabelColor: Colors.white,
          tabs: tabs.map((tab) {
            IconData? icon;
            if (tab != 'ทั้งหมด') {
              icon = categorizedProducts[tab]![0]['icon'];
            } else {
              icon = Icons.all_inbox;
            }
            return Tab(
              text: tab,
              icon: Icon(icon, size: 20),
            );
          }).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: tabs.map((tab) {
          List<Map<String, dynamic>> products =
              tab == 'ทั้งหมด' ? getAllProducts() : categorizedProducts[tab]!;

          return GridView.count(
            crossAxisCount: 2,
            childAspectRatio: 0.70,
            padding: EdgeInsets.all(8),
            children: products.map((product) {
              return Card(
                color: Color(0xFFF8BBD0),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(12)),
                        child: Image.asset(
                          product['image'],
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
                      child: Column(
                        children: [
                          Text(
                            product['name'],
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 14),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4),
                          Text("${product['price']} บาท",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFD81B60))),
                          SizedBox(height: 4),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFFF06292),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              minimumSize: Size(100, 36),
                            ),
                            onPressed: () => addToCart(
                                product['name'], product['price'], product['image']),
                            child: Text("ใส่ตะกร้า"),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            }).toList(),
          );
        }).toList(),
      ),
    );
  }
}
