import 'package:flutter/material.dart';
import 'List_Code.dart';

class Accountpage extends StatelessWidget {
  Accountpage({super.key});

  List<list> lists = [
    list(Icons.account_box,'الحساب','هنا الحساب'),
    list(Icons.password,'تغيير كلمة المرور','هنا كلمة المرور'),
    list(Icons.verified_user,'أسم المستخدم','هنا المستخدم'),
    list(Icons.more,'الكثير','هنا الكثير'),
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
