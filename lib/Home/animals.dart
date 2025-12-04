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
      "image" : "assets/images/lion.png"
    }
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