import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
class ColorsPage extends StatefulWidget {
  const ColorsPage({super.key});

  @override
  State<ColorsPage> createState() => _ColorsState();
}

class _ColorsState extends State<ColorsPage> {
  
  final List<Map> colors = [
    {
      "english" : "Red",
      "arabic" : "أحمر",
      "color" : Colors.red,
      "audio" : "assets/audio/colors/Red.mp3"
    },
    {
      "english" : "Blue",
      "arabic" : "أزرق",
      "color" : Colors.blue,
      "audio" : "assets/audio/colors/Blue.mp3"
    },
    {
      "english" : "Yellow",
      "arabic" : "أصفر",
      "color" : Colors.yellow,
      "audio" : "assets/audio/colors/Yellow.mp3"
    },
    {
      "english" : "Green",
      "arabic" : "أخضر",
      "color" : Colors.green,
      "audio" : "assets/audio/colors/Green.mp3"
    },
    {
      "english" : "Black",
      "arabic" : "أسود",
      "color" : Colors.black,
      "audio" : "assets/audio/colors/Black.mp3"
    },
    {
      "english" : "White",
      "arabic" : "أبيض",
      "color" : Colors.white,
      "audio" : "assets/audio/colors/White.mp3"
    },
    {
      "english" : "Brown",
      "arabic" : "بني",
      "color" : Colors.brown,
      "audio" : "assets/audio/colors/Brown.mp3"
    },
    {
      "english" : "Orange",
      "arabic" : "برتقالي",
      "color" : Colors.orange,
      "audio" : "assets/audio/colors/Orange.mp3"
    },
    {
      "english" : "Pink",
      "arabic" : "وردي",
      "color" : Colors.pink,
      "audio" : "assets/audio/colors/Pink.mp3"
    },
    {
      "english" : "Purple",
      "arabic" : "بنفسجي",
      "color" : Colors.purple,
      "audio" : "assets/audio/colors/Purple.mp3"
      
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
  void toggleFavorite(Map item) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String jsonItem = jsonEncode(item.toString());

    if (favorites.contains(jsonItem)) {
      favorites.remove(jsonItem);
    } else {
      favorites.add(jsonItem);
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
    return Scaffold(
      appBar: AppBar(
        title: Text('Colors' ,style: TextStyle(fontSize: 20, color: Colors.white),),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
              itemCount: colors.length,
              itemBuilder: (context, index) {
                final item = colors[index];
                String jsonItem = jsonEncode(item.toString());
                bool isFavorite = favorites.contains(jsonItem);

                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8.0),
                  elevation: 8,
                  color: Colors.white70,
                  child: ListTile(
                  leading: Container(
                  color: item["color"],
                  width: 50, 
                  height: 50,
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
                          ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("تم اضافته الى المفضلة"))
                          );                       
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
    );
  }
}
