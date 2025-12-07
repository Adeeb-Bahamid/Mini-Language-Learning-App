import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Fruits extends StatefulWidget {
  const Fruits({super.key});

  @override
  State<Fruits> createState() => _FruitsState();
}

class _FruitsState extends State<Fruits> {
  final List<Map<String, String>> fruits = [
    {
      "english": "Apple",
      "arabic": "تفاحة",
      "image": "assets/images/fruits/apple.jpeg",
      "audio": "assets/audio/fruits/apple.mp3"
    },
    {
      "english": "Banana",
      "arabic": "موز",
      "image": "assets/images/fruits/banana.jpeg",
      "audio": "assets/audio/fruits/banana.mp3"
    },
    {
      "english": "Orange",
      "arabic": "برتقال",
      "image": "assets/images/fruits/orange.jpeg",
      "audio": "assets/audio/fruits/orange.mp3"
    },
    {
      "english": "Grapes",
      "arabic": "عنب",
      "image": "assets/images/fruits/grapes.jpeg",
      "audio": "assets/audio/fruits/grapes.mp3"
    },
    {
      "english": "Mango",
      "arabic": "مانجو",
      "image": "assets/images/fruits/mango.jpeg",
      "audio": "assets/audio/fruits/mango.mp3"
    },
    {
      "english": "Pineapple",
      "arabic": "أناناس",
      "image": "assets/images/fruits/pineapple.jpeg",
      "audio": "assets/audio/fruits/pineapple.mp3"
    },
    {
      "english": "Strawberry",
      "arabic": "فراولة",
      "image": "assets/images/fruits/strawberry.jpeg",
      "audio": "assets/audio/fruits/strawberry.mp3"
    },
    {
      "english": "Watermelon",
      "arabic": "بطيخ",
      "image": "assets/images/fruits/watermelon.jpeg",
      "audio": "assets/audio/fruits/watermelon.mp3"
    },
    {
      "english": "Kiwi",
      "arabic": "كيوي",
      "image": "assets/images/fruits/kiwi.jpeg",
      "audio": "assets/audio/fruits/kiwi.mp3"
    },
    {
      "english": "Lemon",
      "arabic": "ليمون",
      "image": "assets/images/fruits/lemon.jpeg",
      "audio": "assets/audio/fruits/lemon.mp3"

    },
  ];


  List<String> favorites = [];
  AudioPlayer player = AudioPlayer();
  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  void loadFavorites() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    favorites = prefs.getStringList("favorites") ?? [] ;
    setState(() {});
  }

  // حفظ مفضلة
  void toggleFavorite(Map<String, String> item) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String jsonItem = jsonEncode(item);

    if (favorites.contains(jsonItem)) {
      favorites.remove(jsonItem);
      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("تم ازالته من المفضلة"))
      ); 
    } else {
      favorites.add(jsonItem);
      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("تم اضافته الى المفضلة"))
      );  
    }

    await prefs.setStringList("favorites", favorites);
    setState(() {});
  }

    // تشغيل الصوت
  void playSound(String path) {
    player.play(AssetSource(path.replaceAll("assets/", "")));
  }
  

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
        title: Text('Fruits',style: TextStyle(fontSize: 20, color: Colors.white)),
        backgroundColor: Colors.blue,
        ),
        backgroundColor: Colors.transparent,
        body: ListView.builder(
              itemCount: fruits.length,
              itemBuilder: (context, index) {
                final item = fruits[index];
                String jsonItem = jsonEncode(item);
                bool isFavorite = favorites.contains(jsonItem);

                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8.0),
                  elevation: 8,
                  color: Colors.white70,
                  child: ListTile(
                  leading: Image.asset(
                  item["image"]!,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  ),
                  title: Text(
                    '${item["english"]!}',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${item["arabic"]!}',
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                   // زر الصوت 🔊
                      IconButton(
                        icon: Icon(Icons.volume_up),
                        onPressed: () {
                          playSound(item["audio"]!);
                        },
                      ),
                      IconButton(
                        icon: Icon(
                          isFavorite ? Icons.star : Icons.star_border,
                          color: isFavorite ? Colors.amber : null,
                        ),
                        onPressed: () {
                          toggleFavorite(item);                       
                        },
                      )
                    ],
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("You selected: ${item["english"]}"))
                    );
                  },
                ),
                );
              }
        )
      )
    );
  }
}
