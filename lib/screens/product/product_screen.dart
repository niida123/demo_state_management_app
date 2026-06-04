import 'package:demo_state_management_app/screens/product/product_form_screen.dart';
import 'package:demo_state_management_app/services/product_service.dart';
import 'package:flutter/material.dart';

import '../../models/product.dart';
import '../../widgets/product_card_widget.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<Product> productList = [];
  ProductService productService = ProductService();

  @override
  void initState() {
    _getAlllProducts();
    super.initState();
  }

  _getAlllProducts() {
    var list = productService.getAllProducts();
    if (list.isEmpty) {
      productService.addProduct(
        Product(id: 1, title: 'Coca Cola', price: 2500, discount: 10),
      );
      productService.addProduct(
        Product(id: 2, title: 'Pepsi', price: 2500, discount: 30),
      );
      setState(() {
        productList = productService.getAllProducts();
      });
    } else {
      setState(() {
        productList = list;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProductFormScreen()),
              ).then((onValue) {
                if (onValue == true) {
                  _getAlllProducts();
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Product created successfully'),
                  ),
                );
              });
            },
            icon: Icon(Icons.add),
          ),
        ],
        backgroundColor: Colors.teal,
        title: Text('Product Screen', style: TextStyle(color: Colors.white)),
      ),
      body: _productListView(),
    );
  }

  _productListView() {
    return ListView.builder(
      itemCount: productList.length,
      itemBuilder: (context, index) {
        var product = productList[index];
        return GestureDetector(
          onTap: () {
            var data = productService.getProductById(product.id ?? 0);
            if(data.id != null){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProductFormScreen(
                  product: data,
                )),
              ).then((onValue) {
                if (onValue == true) {
                  _getAlllProducts();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Product updated successfully'),
                    ),
                  );
                }
              });
            }
          },

          child: ProductCardWidget(
            leading: product.id.toString(),
            title: product.title ?? '',
            subtitle: " Price: ${product.price}៛ Discount: ${product.discount}%",
            onClickIcon: () {
              productService.deleteProduct(product.id ?? 0);
              setState(() {
                productList = productService.getAllProducts();
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Product deleted successfully'),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
