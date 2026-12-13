import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List fruits = ["apple","mango","grapes","apple","mango","grapes","apple","mango","grapes","apple","mango","grapes","apple","mango","grapes"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          SizedBox(
            height: 100,
            width: double.infinity,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: fruits.length,
              itemBuilder: (context,index){
                return Padding(
                  padding: const EdgeInsets.only(right: 5),
                  child: Image.asset("assets/images/apple.png"),
                );
              },
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: ScrollPhysics(),
            itemCount: fruits.length,
            itemBuilder: (context,index){
              return Column(
                children: [
                  ListTile(
                    leading: Text("hello"),
                    title: Text(fruits[index],style: TextStyle(fontWeight: FontWeight.bold),),
                    subtitle: Text("this is subtitle"),
                    trailing: Icon(Icons.star_border),
                  ),
                  Image.asset("assets/images/apple.png")
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
