import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Numbers extends StatefulWidget {
  const Numbers({super.key});

  @override
  State<Numbers> createState() => _NumbersState();
}

class _NumbersState extends State<Numbers> {
  final List<Map<String, String>> numbers = [
  {
    "number" : "1",
    "english": "One",
    "arabic": "واحد",
    "audio": "assets/audio/numbers/One.mp3"
  },
  {
    "number" : "2",
    "english": "Two",
    "arabic": "اثنان",
    "audio": "assets/audio/numbers/Two.mp3"
  },
  {
    "number" : "3",
    "english": "Three", 
    "arabic": "ثلاثة",
    "audio": "assets/audio/numbers/Three.mp3"
  },
  {
    "number" : "4",
    "english": "Four", 
    "arabic": "أربعة",
    "audio": "assets/audio/numbers/Four.mp3"
  },
  {
    "number" : "5",
    "english": "Five", 
    "arabic": "خمسة",
    "audio": "assets/audio/numbers/Five.mp3"
  },
  {
    "number" : "6",
    "english": "Six", 
    "arabic": "ستة",
    "audio": "assets/audio/numbers/Six.mp3"
  },
  {
    "number" : "7",
    "english": "Seven", 
    "arabic": "سبعة",
    "audio": "assets/audio/numbers/Seven.mp3"
  },
  {
    "number" : "8",
    "english": "Eight", 
    "arabic": "ثمانية",
    "audio": "assets/audio/numbers/Eight.mp3"
  },
  {
    "number" : "9",
    "english": "Nine", 
    "arabic": "تسعة",
    "audio": "assets/audio/numbers/Nine.mp3"
  },
  {
    "number" : "10",
    "english": "Ten", 
    "arabic": "عشرة",
    "audio": "assets/audio/numbers/Ten.mp3"
  },
  {
    "number" : "11",
    "english": "Eleven", 
    "arabic": "أحد عشر",
    "audio": "assets/audio/numbers/Eleven.mp3"
  },
  {
    "number" : "12",
    "english": "Twelve", 
    "arabic": "اثنا عشر",
    "audio": "assets/audio/numbers/Twelve.mp3"
  },
  {
    "number" : "13",
    "english": "Thirteen", 
    "arabic": "ثلاثة عشر",
    "audio": "assets/audio/numbers/Thirteen.mp3"
  },
  {
    "number" : "14",
    "english": "Fourteen", 
    "arabic": "أربعة عشر",
    "audio": "assets/audio/numbers/Fourteen.mp3"
  },
  {
    "number" : "15",
    "english": "Fifteen", 
    "arabic": "خمسة عشر",
    "audio": "assets/audio/numbers/Fifteen.mp3"
  },
  {
    "number" : "16",
    "english": "Sixteen", 
    "arabic": "ستة عشر",
    "audio": "assets/audio/numbers/Sixteen.mp3"
  },
  {
    "number" : "17",
    "english": "Seventeen", 
    "arabic": "سبعة عشر",
    "audio": "assets/audio/numbers/Seventeen.mp3"
  },
  {
    "number" : "18",
    "english": "Eighteen", 
    "arabic": "ثمانية عشر",
    "audio": "assets/audio/numbers/Eighteen.mp3"
  },
  {
    "number" : "19",
    "english": "Nineteen", 
    "arabic": "تسعة عشر",
    "audio": "assets/audio/numbers/Nineteen.mp3"
  },
  {
    "number" : "20",
    "english": "Twenty", 
    "arabic": "عشرون",
    "audio": "assets/audio/numbers/Twenty.mp3"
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
        title: Text('Numbers',style: TextStyle(fontSize: 20, color: Colors.white)),
        backgroundColor: Colors.blue,
        ),
        backgroundColor: Colors.transparent,
        body: ListView.builder(
              itemCount: numbers.length,
              itemBuilder: (context, index) {
                final item = numbers[index];
                String jsonItem = jsonEncode(item);
                bool isFavorite = favorites.contains(jsonItem);

                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8.0),
                  elevation: 8,
                  color: Colors.white70,
                  child: ListTile(
                  leading: CircleAvatar(
                    child: Text('${index+1}', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),),
                    backgroundColor: Colors.purple,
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
