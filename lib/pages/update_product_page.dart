import 'package:flutter/material.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/services/update_product.dart';
import 'package:store_app/widgets/custom_text_field.dart';
import 'package:store_app/widgets/custome_button.dart';

class UpdateProductPage extends StatelessWidget {
  UpdateProductPage({
    super.key,
    this.productName,
    this.Price,
    this.Description,
    this.Image,
  });
  static String id = 'UpdateProductPage';
  String? productName, Description, Image, Price;
  @override
  Widget build(BuildContext context) {
        ProductModel product = ModalRoute.of(context)!.settings.arguments as ProductModel; 
    return Scaffold(
      appBar: AppBar(
        title: Text('Update Product', style: TextStyle(color: Colors.black)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextField(
              hintText: ' Product Name',
              onChanged: (data) {
                productName = data;
              },
            ),
            SizedBox(height: 20),
            CustomTextField(
              hintText: ' Product Price',
              onChanged: (data) {
                Price = data;
              },
              inputType: TextInputType.number,
            ),
            SizedBox(height: 20),
            CustomTextField(
              hintText: ' Product Description',
              onChanged: (data) {
                Description = data;
              },
            ),
            SizedBox(height: 20),
            CustomTextField(
              hintText: ' Product Image',
              onChanged: (data) {
                Image = data;
              },
            ),
            SizedBox(height: 30),
            CustomButton(
              bottonName: 'Update Product',
              onTap: () {
                UpdateProductServices().updateProduct(
                  title: productName!,
                  price: Price!,
                  description: Description!,
                  image: Image!,
                  category: product.category,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
