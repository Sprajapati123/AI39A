import 'package:ai39a/model/product_model.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  ProductModel? data;

  ProductCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Text("hello"),
          title: Text(
            data?.name ?? "----",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text("this is subtitle"),
          trailing: Icon(Icons.star_border),
        ),
        Image.asset("assets/images/apple.png"),
      ],
    );
  }
}
