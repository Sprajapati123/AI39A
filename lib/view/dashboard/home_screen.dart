import 'package:ai39a/view/dashboard/widgets/product_card.dart';
import 'package:ai39a/viewmodel/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewModel>().getAllProduct();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductViewModel>();
    return Scaffold(
      body: ListView(
        children: [
          SizedBox(
            height: 100,
            width: double.infinity,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: 10,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 5),
                  child: Image.asset("assets/images/apple.png"),
                );
              },
            ),
          ),

          vm.loading
              ? Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: ListTile(
                    title: Container(height: 10,width: 100, color: Colors.white),
                    subtitle: Container(height: 10,width: 100, color: Colors.white),
                    leading: Container(height: 50,width:50,color: Colors.white),
                  )
                )
              : vm.allProduct == null
              ? Text("No product to display")
              : ListView.builder(
                  shrinkWrap: true,
                  physics: ScrollPhysics(),
                  itemCount: vm.allProduct?.length,
                  itemBuilder: (context, index) {
                    return ProductCard(data: vm.allProduct![index]);
                  },
                ),
        ],
      ),
    );
  }
}
