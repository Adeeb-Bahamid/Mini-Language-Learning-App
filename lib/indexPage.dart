import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:mini_language_learning/Quiz.dart';
import 'package:mini_language_learning/favorites.dart';
import 'package:mini_language_learning/home.dart';

class Indexpage extends StatefulWidget {
  const Indexpage({super.key});

  @override
  State<Indexpage> createState() => _IndexpageState();
}

class _IndexpageState extends State<Indexpage> {
  int _bottomNavbar=0;
  List<Widget>_pages=[
    HomePage(),
    QuizPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return  Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/backgroundPN.jpeg"),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.white.withOpacity(0.2),
            BlendMode.dstATop
          )
        )
      ),
      child: Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            'Learn English Basics',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),        
        backgroundColor: Colors.blue,
      ),
      backgroundColor: Colors.transparent,
      drawer: Drawer(
        child:  ListView(
            children: [
              DrawerHeader(
                child:Center(child: Text('القائمة الجانبية'))
              ),
              ListTile(
                    leading:Icon(Icons.home,color: Colors.purple,) ,
                    title: Text('page home'),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
                    },
              ),
              ListTile(
                    leading:Icon(Icons.star, color: Colors.amber,) ,
                    title: Text('Favorites'),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Favorites()));
                    },
              )
            ]
        )
      ),
      body: IndexedStack(
        index: _bottomNavbar,
        children:_pages ,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _bottomNavbar,
        onTap: (index){
          setState(() {
            _bottomNavbar=index;
          });
        },
        unselectedItemColor: Colors.grey[600],
        selectedItemColor: Colors.purple,
        items: [
          BottomNavigationBarItem(label: 'الرئيسية', icon: Icon(Icons.home)),
          BottomNavigationBarItem(label: 'Quiz', icon: Icon(Icons.quiz))
        ],
      ),
    ),
  );
  }
}

