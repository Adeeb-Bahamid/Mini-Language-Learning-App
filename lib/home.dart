import 'package:flutter/material.dart';
import 'package:mini_language_learning/Home/animals.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Learn English Basics', style: TextStyle(color: Colors.white, fontSize: 18),),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _navigation(context, 'Animals', Animals(), Colors.green, Icons.pets)
            ],
          ),
        )
      ),
    );
  }
}


Widget _navigation(BuildContext context, String title, Widget page, Color color, IconData icon){
  return Card(
    margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
    elevation: 5,
    child: InkWell(
      onTap: () {
        Navigator.push(
          context, 
          MaterialPageRoute(builder: (context) => page)
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Icon(icon, color: Colors.white, size: 30,),
            Text(
              title,
              style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    ),
  );
}