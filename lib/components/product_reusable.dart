import 'package:flutter/material.dart';
class ProductCardReusable extends StatelessWidget {
  final String name;
  final String color;
  final String price;
  final String imageUrl;
  const new({
    super.key,
    required this.name,
    required this.color,
    required this.price,
    required this.imageUrl
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 200,
          height: 130,
          decoration: BoxDecoration(
            // color: Colors.red,
              image: DecorationImage(image: NetworkImage(imageUrl),
                  fit: BoxFit.fill)
          ),
        ),
        Text(name,style: TextStyle(fontSize: 16),),
        Text(color,style: TextStyle(color: Colors.grey,fontSize: 12),),
        Text(price,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
      ],
    );
  }
}