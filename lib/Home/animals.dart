import 'package:flutter/material.dart';

class Animals extends StatefulWidget {
  const Animals({super.key});

  @override
  State<Animals> createState() => _AnimalsState();
}

class _AnimalsState extends State<Animals> {
  final List<Map<String, String>> animals = [
    {
      "english" : "Lion",
      "arabic" : "أسد",
      "image" : "assets/images/Lion.png"
    },
    {
      "english" : "Cat",
      "arabic" : "قطة",
      "image" : "assets/images/Cat.jpeg"
    },
    {
      "english" : "Dog",
      "arabic" : "كلب",
      "image" : "assets/images/Dog.jpeg"
    },
    {
      "english" : "Tiger",
      "arabic" : "نمر",
      "image" : "assets/images/Tiger.jpeg"
    },
    {
      "english" : "Cow",
      "arabic" : "بقرة",
      "image" : "assets/images/Cow.jpeg"
    },
    {
      "english" : "Camel",
      "arabic" : "جمل",
      "image" : "assets/images/Camel.jpeg"
    },
    {
      "english" : "Horse",
      "arabic" : "حصان",
      "image" : "assets/images/Horse.jpeg"
    },
    {
      "english" : "Monkey",
      "arabic" : "قرد",
      "image" : "assets/images/Monkey.jpeg"
    },
    {
      "english" : "Giraffe",
      "arabic" : "زرافة",
      "image" : "assets/images/Giraffe.jpeg"
    },
    {
      "english" : "Elephant",
      "arabic" : "فيل",
      "image" : "assets/images/Elephant.jpeg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animals'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
              itemCount: animals.length,
              itemBuilder: (context, index) {
                final item = animals[index];
                return 
                ListTile(
                  leading: Image.asset(
                  item["image"]!,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  ),
                  title: Text(
                    item["english"]!,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    item["arabic"]!,
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                  trailing: Icon(Icons.star_border),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("You selected: ${item["english"]}"))
                    );
                  },
                );
              }
      )
    );
  }
}