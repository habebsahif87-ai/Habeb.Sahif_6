import 'package:flutter/material.dart';
import 'List_Code.dart';

class Searchpage extends StatelessWidget {
  Searchpage({super.key});

  List<list> lists = [
    list(Icons.book,'كتب','هنا الكتب'),
    list(Icons.food_bank,'الطعام','هنا الطعام'),
    list(Icons.money,'المال','هنا المال'),
    list(Icons.photo_album_outlined,'الصور','هنا الصور'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: ListView.builder(
        itemCount: lists.length,
        itemBuilder: (context,index){
          return ListTile(
            leading: Icon(lists[index].icon),
            title: Text(lists[index].title),
            subtitle: Text(lists[index].subtitle),
            onTap: (){
              print(lists[index].title);
            },
          );
        },
      ),
    );
  }
}