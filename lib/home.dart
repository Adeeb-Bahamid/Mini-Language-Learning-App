import 'package:flutter/material.dart';
import 'package:mini_language_learning/Home/animals.dart';
import 'package:mini_language_learning/Home/colors.dart';
import 'package:mini_language_learning/Home/fruits.dart';
import 'package:mini_language_learning/Home/numbers.dart';
import 'package:mini_language_learning/favorites.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
            'Home',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),        
        backgroundColor: const Color.fromARGB(88, 96, 125, 139),
      ), 
      backgroundColor: Colors.transparent,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _navigation(context, 'Animals', Animals(), Colors.green, Icons.pets),
              _navigation(context, 'Colors', ColorsPage(), Colors.blue, Icons.color_lens),
              _navigation(context, 'Fruits', Fruits(), Colors.deepOrange, Icons.apple),
              _navigation(context, 'Numbers', Numbers(), Colors.blueGrey, Icons.numbers_rounded),
            ],
          ),
        )
      ),
    )
    );
  }
}


Widget _navigation(BuildContext context, String title, Widget page, Color color, IconData icon){
  return Card(
    margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
    elevation: 10,
    child: InkWell(
      onTap: () {
        Navigator.push(
          context, 
          MaterialPageRoute(builder: (context) => page)
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20),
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
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    ),
  );
}

