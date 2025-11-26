import 'package:flutter/material.dart';
import 'home_page.dart';
import 'setting_page.dart';
import 'shearch.dart';
import 'acount_page.dart';
class index extends StatefulWidget {
  const index({super.key});

  @override
  State<index> createState() => _indexState();
}

class _indexState extends State<index> {
  int bottomnavbar=0;
  List<Widget> pages=[
    home(),
    search(),
    setting(),
    acount() ];

  String gittitle(int index){
    switch(index){
      case 0:
        return 'الصفحة الرئيسية';
      case 1:
        return 'البحث';
      case 2:
        return 'الاعدادات';
      case 3:
        return 'الحساب';
      default:
        return 'صفحة';
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(gittitle(bottomnavbar)),
        backgroundColor: Colors.blue,
      ),
      body: IndexedStack(
        index:bottomnavbar ,
        children:pages ,
      ),
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: bottomnavbar,
          onTap: (index){
            setState(() {
              bottomnavbar=index;
            });
          },
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home,),label: "الصفحة الرئسية"),
            BottomNavigationBarItem(icon: Icon(Icons.search,),label: "البحث"),
            BottomNavigationBarItem(icon: Icon(Icons.settings,),label: "الاعدادات"),
            BottomNavigationBarItem(icon: Icon(Icons.account_box,),label: "الحساب"),

          ]
      ),
    );

  }
}