import 'package:ai39a/model/product_model.dart';
import 'package:ai39a/view/add_product_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class ProductCard extends StatelessWidget {
  ProductModel? data;

  ProductCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Slidable(
      // Specify a key if the Slidable is dismissible.
      key: const ValueKey(0),

      // The end action pane is the one at the right or the bottom side.
      endActionPane: ActionPane(
        motion: ScrollMotion(),
        children: [
          SlidableAction(
            // An action can be bigger than the others.
            flex: 2,
            onPressed: (context) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AddProductScreen(productId: data?.id ?? ""),
                ),
              );
            },
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            icon: Icons.edit,
            label: 'Edit',
          ),
          SlidableAction(
            onPressed: (context) {},
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Delete',
          ),
        ],
      ),

      // The child of the Slidable is what the user sees when the
      // component is not dragged.
      child: Card(
        child: ListTile(
          leading: CachedNetworkImage(
            height: 100,
            width: 100,

            imageUrl: data?.imageUrl ?? "https://media.istockphoto.com/id/1147544807/vector/thumbnail-image-vector-graphic.jpg?s=612x612&w=0&k=20&c=rnCKVbdxqkjlcs3xH87-9gocETqpspHFXu5dIGB4wuM=",

            placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator()),

            errorWidget: (context, url, error) => const Icon(Icons.error),
          ),
          title: Text(
            data?.name ?? "----",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text("${data?.price}"), Text("${data?.description}")],
          ),
          trailing: Icon(Icons.star_border),
        ),
      ),
    );
  }
}
