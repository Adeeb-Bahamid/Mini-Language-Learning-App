// import 'dart:convert';
// import 'package:audioplayers/audioplayers.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class Animals extends StatefulWidget {
//   const Animals({super.key});

//   @override
//   State<Animals> createState() => _AnimalsState();
// }

// class _AnimalsState extends State<Animals> {
//   final List<Map<String, String>> animals = [
//     {
//       "english" : "Lion",
//       "arabic" : "أسد",
//       "image" : "assets/images/animals/Lion.png",
//       "audio" : "assets/audio/animals/Lion.mp3"
//     },
//     {
//       "english" : "Cat",
//       "arabic" : "قطة",
//       "image" : "assets/images/animals/Cat.jpeg",
//       "audio" : "assets/audio/animals/Cat.mp3"
//     },
//     {
//       "english" : "Dog",
//       "arabic" : "كلب",
//       "image" : "assets/images/animals/Dog.jpeg",
//       "audio" : "assets/audio/animals/Dog.mp3"
//     },
//     {
//       "english" : "Tiger",
//       "arabic" : "نمر",
//       "image" : "assets/images/animals/Tiger.jpeg",
//       "audio" : "assets/audio/animals/Tiger.mp3"
//     },
//     {
//       "english" : "Cow",
//       "arabic" : "بقرة",
//       "image" : "assets/images/animals/Cow.jpeg",
//       "audio" : "assets/audio/animals/Cow.mp3"
//     },
//     {
//       "english" : "Camel",
//       "arabic" : "جمل",
//       "image" : "assets/images/animals/Camel.jpeg",
//       "audio" : "assets/audio/animals/Camel.mp3"
//     },
//     {
//       "english" : "Horse",
//       "arabic" : "حصان",
//       "image" : "assets/images/animals/Horse.jpeg",
//       "audio" : "assets/audio/animals/Horse.mp3"
//     },
//     {
//       "english" : "Monkey",
//       "arabic" : "قرد",
//       "image" : "assets/images/animals/Monkey.jpeg",
//       "audio" : "assets/audio/animals/Monkey.mp3"
//     },
//     {
//       "english" : "Giraffe",
//       "arabic" : "زرافة",
//       "image" : "assets/images/animals/Giraffe.jpeg",
//       "audio" : "assets/audio/animals/Giraffe.mp3"
//     },
//     {
//       "english" : "Elephant",
//       "arabic" : "فيل",
//       "image" : "assets/images/animals/Elephant.jpeg",
//       "audio" : "assets/audio/animals/Elephant.mp3"
//     },
//   ];

//   List<String> favorites = [];
//   AudioPlayer player = AudioPlayer();
//   @override
//   void initState() {
//     super.initState();
//     loadFavorites();
//   }

//   void loadFavorites() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     favorites = prefs.getStringList("favorites") ?? [] ;
//     setState(() {});
//   }

//   // حفظ مفضلة
//   void toggleFavorite(Map<String, String> item) async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();

//     String jsonItem = jsonEncode(item);

//     if (favorites.contains(jsonItem)) {
//       favorites.remove(jsonItem);
//       ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("تم ازالته من المفضلة"))
//       ); 
//     } else {
//       favorites.add(jsonItem);
//       await prefs.setString("favorites", jsonItem);
//       ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("تم اضافته الى المفضلة"))
//       );  
//     }

//     // await prefs.setStringList("favorites", favorites);
//     setState(() {});
//   }

//     // تشغيل الصوت
//   void playSound(String path) {
//     player.play(AssetSource(path.replaceAll("assets/", "")));
//   }
  

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Animals',style: TextStyle(fontSize: 20, color: Colors.white)),
//         backgroundColor: Colors.blue,
//       ),
//       body: ListView.builder(
//               itemCount: animals.length,
//               itemBuilder: (context, index) {
//                 final item = animals[index];
//                 String jsonItem = jsonEncode(item);
//                 bool isFavorite = favorites.contains(jsonItem);

//                 return Card(
//                   margin: EdgeInsets.symmetric(vertical: 8.0),
//                   elevation: 8,
//                   color: Colors.white70,
//                   child: ListTile(
//                   leading: Image.asset(
//                   item["image"]!,
//                   width: 50,
//                   height: 50,
//                   fit: BoxFit.cover,
//                   ),
//                   title: Text(
//                     '${item["english"]!}',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   subtitle: Text(
//                     '${item["arabic"]!}',
//                     style: TextStyle(fontSize: 16, color: Colors.grey[700]),
//                   ),
//                   trailing: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                    // زر الصوت 🔊
//                       IconButton(
//                         icon: Icon(Icons.volume_up),
//                         onPressed: () {
//                           playSound(item["audio"]!);
//                         },
//                       ),
//                       IconButton(
//                         icon: Icon(
//                           isFavorite ? Icons.star : Icons.star_border,
//                           color: isFavorite ? Colors.amber : null,
//                         ),
//                         onPressed: () {
//                           toggleFavorite(item);                      
//                         },
//                       )
//                     ],
//                   ),
//                   onTap: () {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text("You selected: ${item["english"]}"))
//                     );
//                   },
//                 ),
//                 );
//               }
//       )
//     );
//   }
// }




import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
      "image" : "assets/images/animals/Lion.png",
      "audio" : "assets/audio/animals/Lion.mp3"
    },
    {
      "english" : "Cat",
      "arabic" : "قطة",
      "image" : "assets/images/animals/Cat.jpeg",
      "audio" : "assets/audio/animals/Cat.mp3"
    },
    {
      "english" : "Dog",
      "arabic" : "كلب",
      "image" : "assets/images/animals/Dog.jpeg",
      "audio" : "assets/audio/animals/Dog.mp3"
    },
    {
      "english" : "Tiger",
      "arabic" : "نمر",
      "image" : "assets/images/animals/Tiger.jpeg",
      "audio" : "assets/audio/animals/Tiger.mp3"
    },
    {
      "english" : "Cow",
      "arabic" : "بقرة",
      "image" : "assets/images/animals/Cow.jpeg",
      "audio" : "assets/audio/animals/Cow.mp3"
    },
    {
      "english" : "Camel",
      "arabic" : "جمل",
      "image" : "assets/images/animals/Camel.jpeg",
      "audio" : "assets/audio/animals/Camel.mp3"
    },
    {
      "english" : "Horse",
      "arabic" : "حصان",
      "image" : "assets/images/animals/Horse.jpeg",
      "audio" : "assets/audio/animals/Horse.mp3"
    },
    {
      "english" : "Monkey",
      "arabic" : "قرد",
      "image" : "assets/images/animals/Monkey.jpeg",
      "audio" : "assets/audio/animals/Monkey.mp3"
    },
    {
      "english" : "Giraffe",
      "arabic" : "زرافة",
      "image" : "assets/images/animals/Giraffe.jpeg",
      "audio" : "assets/audio/animals/Giraffe.mp3"
    },
    {
      "english" : "Elephant",
      "arabic" : "فيل",
      "image" : "assets/images/animals/Elephant.jpeg",
      "audio" : "assets/audio/animals/Elephant.mp3"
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
    favorites = prefs.getStringList("favorites") ?? [];
    setState(() {});
  }

  void toggleFavorite(Map<String, String> item) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String jsonItem = jsonEncode(item);

    if (favorites.contains(jsonItem)) {
      favorites.remove(jsonItem);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("تم إزالته من المفضلة")),
      );
    } else {

      favorites.add(jsonItem);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("تم إضافته إلى المفضلة")),
      );
    }

    await prefs.setStringList("favorites", favorites);

    setState(() {});
  }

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
        title: Text('Animals',style: TextStyle(fontSize: 20, color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      backgroundColor: Colors.transparent,
      body: ListView.builder(
              itemCount: animals.length,
              itemBuilder: (context, index) {
                final item = animals[index];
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
    ));
  }
}

