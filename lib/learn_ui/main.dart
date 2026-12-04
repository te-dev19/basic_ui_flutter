import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:hugeicons/styles/stroke_rounded.dart';

import '../components/product_reusable.dart';
void main(){
  runApp(RootWidget());
}
class RootWidget extends StatelessWidget {
  const RootWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),);
  }
}
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Image.network("https://www.sofacompress.com/wp-content/uploads/2025/02/sofa-compress-logo.png",scale: 12,),
              SizedBox(
                height: 20,
              ),
              Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Sofa',
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      filled: true,
                      fillColor: const Color(0xFFF0F0F0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      suffixIcon: FilledButton(
                        onPressed: () {},
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFFFF6000)),
                        child: const Text('Search'),
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: 400,
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  image: DecorationImage(image: NetworkImage("https://static.vecteezy.com/system/resources/thumbnails/063/182/177/small/contemporary-gray-fabric-sofa-perfect-for-modern-living-room-decor-and-interior-design-enhancements-photo.jpeg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("New Arrivals",style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              Expanded(
                child: GridView(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 220
                ),
                  children: [
                    ProductCardReusable(
                      name: "Taylor Plush 4-Piece\nModular Chaise",
                      color: "1 Color",
                      price: "\$293.00",
                      imageUrl: "https://www.caffelattehome.com/img/product-page/otter-single-sofa/slide/otter-single-sofa-1.png",
                    ),
                    ProductCardReusable(
                      name: "Taylor Plush 4-Piece\nModular Chaise",
                      color: "1 Color",
                      price: "\$50.00",
                      imageUrl: "https://static.vecteezy.com/system/resources/thumbnails/055/540/019/small/modern-gray-fabric-chair-with-wooden-legs-stylish-comfortable-seating-furniture-home-decor-accent-piece-free-png.png",
                    ),
                    ProductCardReusable(
                      name: "Special Sofa\nModular Chaise",
                      color: "1 Color",
                      price: "\$5000.00",
                      imageUrl: "https://r2.imeshh.com/2026/07/10131157/Seating_Sofas_Chaise-Rust_01-300x300.png",
                    ),
                    ProductCardReusable(
                      name: "Modern Sofa\nModular Chaise",
                      color: "1 Color",
                      price: "\$1500.00",
                      imageUrl: "https://www.mcmhouse.com/cdn/shop/files/JeanModular_Mocha_2Piece_6768865542229_42258907988053_A_7795804b-8690-415f-afc3-33d8b3a224a8.png?v=1792957440&width=3840",
                    ),
                    ProductCardReusable(
                      name: "Queenie Sofa\nModular Chaise",
                      color: "1 Color",
                      price: "\$590.00",
                      imageUrl: "https://www.bauhaus.co.nz/cdn/shop/files/bauhaus-linear-l-shape-sofa-leather-black-13_2048x2048.png?v=1791840332",
                    ),
                  ],),)
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(label: "Shop",icon: HugeIcon(icon: HugeIconsStrokeRounded.shoppingBasket01)),
            BottomNavigationBarItem(label: "Category",icon: HugeIcon(icon: HugeIconsStrokeRounded.gridView)),
            BottomNavigationBarItem(label: "Cart",icon: HugeIcon(icon: HugeIconsStrokeRounded.shoppingCartCheckIn02)),
            BottomNavigationBarItem(label: "Me",icon:HugeIcon(icon: HugeIconsStrokeRounded.strokeRoundedCowboyHat)),
          ]),
    );
  }
}




