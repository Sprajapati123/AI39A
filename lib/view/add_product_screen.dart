import 'dart:math';

import 'package:ai39a/model/product_model.dart';
import 'package:ai39a/viewmodel/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class AddProductScreen extends StatefulWidget {
  final productId;
  const AddProductScreen({super.key,this.productId});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = context.read<ProductViewModel>();
    return Scaffold(
      appBar: AppBar(title: Text(widget.productId == null ? "Add Product" : "Update Product")),
      body: Column(
        children: [
          TextFormField(
            controller: nameController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              // label: Text("Email"),
              hint: Text("product name"),
              filled: true,
              fillColor: Colors.grey.shade100,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),

              // errorBorder: ,
              // disabledBorder: ,
            ),
          ),

          SizedBox(height: 20),

          TextFormField(
            controller: priceController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              // label: Text("Email"),
              hint: Text("Rs 20"),
              filled: true,
              fillColor: Colors.grey.shade100,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),

              // errorBorder: ,
              // disabledBorder: ,
            ),
          ),

          SizedBox(height: 20),

          TextFormField(
            controller: descController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              // label: Text("Email"),
              hint: Text("product description"),
              filled: true,
              fillColor: Colors.grey.shade100,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),

              // errorBorder: ,
              // disabledBorder: ,
            ),
          ),

          SizedBox(height: 20),
          vm.loading
              ? CircularProgressIndicator()
              : SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () async {
                      if(widget.productId == null ){
                        final model = ProductModel(
                          id: "",
                          name: nameController.text,
                          price: double.parse(priceController.text),
                          description: descController.text,
                        );
                        final success = await vm.addProduct(model);
                        if (success) {
                          Fluttertoast.showToast(
                            msg: "product added successfully",
                          );
                          Navigator.pop(context);
                        } else {
                          Fluttertoast.showToast(msg: vm.error.toString());
                        }
                      }else{
                        //update
                      }

                    },
                    child: Text(widget.productId == null ? "Add Product" : "Update Product"),
                  ),
                ),
        ],
      ),
    );
  }
}
