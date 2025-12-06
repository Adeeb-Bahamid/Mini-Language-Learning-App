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
      "color" : Colors.red
    },
    {
      "english" : "Blue",
      "arabic" : "أزرق",
      "color" : Colors.blue
    },
    {
      "english" : "Yellow",
      "arabic" : "أصفر",
      "color" : Colors.yellow
    },
    {
      "english" : "Green",
      "arabic" : "أخضر",
      "color" : Colors.green
    },
    {
      "english" : "Black",
      "arabic" : "أسود",
      "color" : Colors.black
    },
    {
      "english" : "White",
      "arabic" : "أبيض",
      "color" : Colors.white
    },
    {
      "english" : "Brown",
      "arabic" : "بني",
      "color" : Colors.brown
    },
    {
      "english" : "Orange",
      "arabic" : "برتقالي",
      "color" : Colors.orange
    },
    {
      "english" : "Pink",
      "arabic" : "وردي",
      "color" : Colors.pink
    },
    {
      "english" : "Purple",
      "arabic" : "بنفسجي",
      "color" : Colors.purple
      
    },
  ];

  List<String> favorites = [];
//   AudioPlayer player = AudioPlayer();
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

  //   // تشغيل الصوت
//   void playSound(String path) {
//     player.play(AssetSource(path.replaceAll("assets/", "")));
//   }
  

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
 //                   // زر الصوت 🔊
                      // IconButton(
                      //   icon: Icon(Icons.volume_up),
                      //   onPressed: () {
                      //     playSound(item["sound"]!);
                      //   },
                      // ),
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
