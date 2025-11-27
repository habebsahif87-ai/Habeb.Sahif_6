import 'package:flutter/material.dart';
import 'List_Code.dart';

class Settingspage extends StatelessWidget {
  Settingspage({super.key});

  List<list> lists = [
    list(Icons.change_circle,'التغيرات','هنا التغيرات'),
    list(Icons.settings,'الاعدادات','هنا الاعدادات'),
    list(Icons.help,'المساعدة','هنا المساعدة'),
    list(Icons.info,'المعلومات','هنا المعلومات'),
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
