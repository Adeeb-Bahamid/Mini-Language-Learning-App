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
  
  final List<Map<String, String>> colors = [
    {
      "english" : "Red",
      "arabic" : "أحمر",
      "color" : "0xFFF44336",
      "audio" : "assets/audio/colors/Red.mp3"
    },
    {
      "english" : "Blue",
      "arabic" : "أزرق",
      "color" : "0xFF2196F3",
      "audio" : "assets/audio/colors/Blue.mp3"
    },
    {
      "english" : "Yellow",
      "arabic" : "أصفر",
      "color" : "0xFFFFEB3B",
      "audio" : "assets/audio/colors/Yellow.mp3"
    },
    {
      "english" : "Green",
      "arabic" : "أخضر",
      "color" : "0xFF4CAF50",
      "audio" : "assets/audio/colors/Green.mp3"
    },
    {
      "english" : "Black",
      "arabic" : "أسود",
      "color" : "0xFF000000",
      "audio" : "assets/audio/colors/Black.mp3"
    },
    {
      "english" : "White",
      "arabic" : "أبيض",
      "color" : "0xFFFFFFFF",
      "audio" : "assets/audio/colors/White.mp3"
    },
    {
      "english" : "Brown",
      "arabic" : "بني",
      "color" : "0xFF795548",
      "audio" : "assets/audio/colors/Brown.mp3"
    },
    {
      "english" : "Orange",
      "arabic" : "برتقالي",
      "color" : "0xFFFF9800",
      "audio" : "assets/audio/colors/Orange.mp3"
    },
    {
      "english" : "Pink",
      "arabic" : "وردي",
      "color" : "0xFFE91E63",
      "audio" : "assets/audio/colors/Pink.mp3"
    },
    {
      "english" : "Purple",
      "arabic" : "بنفسجي",
      "color" : "0xFF9C27B0",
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
        title: Text('Colors' ,style: TextStyle(fontSize: 20, color: Colors.white),),
        backgroundColor: Colors.blue,
      ),
      backgroundColor: Colors.transparent,
      body: ListView.builder(
              itemCount: colors.length,
              itemBuilder: (context, index) {
                final item = colors[index];
                String jsonItem = jsonEncode(item);
                bool isFavorite = favorites.contains(jsonItem);

                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8.0),
                  elevation: 8,
                  color: Colors.white70,
                  child: ListTile(
                  leading: Container(
                  color: Color(int.parse(item["color"]!)),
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
