import 'package:flutter/material.dart';
import 'package:store_app/models/product_model.dart';

class customCard extends StatelessWidget {
  ProductModel product;
  customCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 130,
          width: 220,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 0,
                blurRadius: 40,
                offset: Offset(10, 10),
              ),
            ],
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, 'UpdateProductPage');
            },
            child: Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      this.product.title.substring(0, 6),
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                         this.product.price.toString() + '\$',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                        Icon(Icons.favorite_border, color: Colors.red),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: -55,
          left: 100,
          child: Image.network(
            this.product.image
            ,
            height: 120,
            width: 100,
          ),
        ),
      ],
    );
  }
}
