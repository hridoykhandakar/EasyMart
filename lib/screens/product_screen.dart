import 'package:easy_mart/providers/product_provider.dart';
import 'package:easy_mart/widgets/error_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // Future.microtask(() {
    //   Provider.of<ProductProvider>(context, listen: false).fetchProducts();
    // });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductProvider>(context, listen: false).fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Products ${productProvider.products.length}"),
        centerTitle: true,
      ),

      body: Consumer<ProductProvider>(
        builder: (context, productProvider, child) {
          if (productProvider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (productProvider.error.isNotEmpty) {
            CustomErrorWidget(
              message: productProvider.error,
              onRetry: () {
                productProvider.fetchProducts();
              },
            );
          }
          return GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 24,
            ),
            itemCount: productProvider.products.length,
            itemBuilder: (BuildContext context, int index) {
              final product = productProvider.products[index];
              return Card(
                child: Column(
                  children: [
                    Expanded(
                      child: Image.network(product.image, fit: BoxFit.cover),
                    ),
                    Text(product.title),
                  ],
                ),
              );
              return null;
            },
          );
        },
      ),
    );
  }
}
