import 'package:flutter/material.dart';

import '../../models/product.dart';
import '../../services/product_service.dart';

class ProductFormScreen extends StatefulWidget {
  Product? product;
  ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  var productNameController = TextEditingController();
  var productPriceController = TextEditingController();
  var productDiscountController = TextEditingController();
  var productService = ProductService();

  @override
  void initState() {
    if (widget.product != null) {
      productNameController.text = '${widget.product?.title}';
      productPriceController.text = '${widget.product?.price}';
      productDiscountController.text = '${widget.product?.discount}';
    }
    super.initState();
  }

  _onCreateProduct() {
    if (productNameController.text.isEmpty) {
      return;
    }
    if (productPriceController.text.isEmpty) {
      return;
    }
    if (productDiscountController.text.isEmpty) {
      return;
    }
    var name = productNameController.text;
    var price = productPriceController.text;
    var discount = productDiscountController.text;
    if (widget.product != null) {
      productService.updateProduct(
        Product(
          id: widget.product?.id,
          title: name,
          price: double.parse(price),
          discount: double.parse(discount),
        ),
      );
      Navigator.pop(context, true);
      return;
    }
    productService.addProduct(
      Product(
        id: 0,
        title: name,
        price: double.parse(price),
        discount: double.parse(discount),
      ),
    );
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.teal,
        title: Text(
          widget.product?.id == null ? 'Create Product' : 'Update Product',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            TextField(
              controller: productNameController,
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: productPriceController,
              decoration: InputDecoration(
                labelText: 'Price',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: productDiscountController,
              decoration: InputDecoration(
                labelText: 'Discount',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                _onCreateProduct();
              },
              child: Text(
                widget.product?.id == null ? 'Save' : 'Update',
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.teal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
