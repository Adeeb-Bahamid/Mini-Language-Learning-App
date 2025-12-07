// import 'dart:convert';

// import 'package:audioplayers/audioplayers.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class Favorites extends StatefulWidget {
//   const Favorites({super.key});

//   @override
//   State<Favorites> createState() => _FavoritesState();
// }

// class _FavoritesState extends State<Favorites> {
// //   List<Map<String, String>> allList = 
// //   [
// //     {
// //       "english" : "Lion",
// //       "arabic" : "أسد",
// //       "image" : "assets/images/animals/Lion.png",
// //       "audio" : "assets/audio/animals/Lion.mp3"
// //     },
// //     {
// //       "english" : "Cat",
// //       "arabic" : "قطة",
// //       "image" : "assets/images/animals/Cat.jpeg",
// //       "audio" : "assets/audio/animals/Cat.mp3"
// //     },
// //     {
// //       "english" : "Dog",
// //       "arabic" : "كلب",
// //       "image" : "assets/images/animals/Dog.jpeg",
// //       "audio" : "assets/audio/animals/Dog.mp3"
// //     },
// //     {
// //       "english" : "Tiger",
// //       "arabic" : "نمر",
// //       "image" : "assets/images/animals/Tiger.jpeg",
// //       "audio" : "assets/audio/animals/Tiger.mp3"
// //     },
// //     {
// //       "english" : "Cow",
// //       "arabic" : "بقرة",
// //       "image" : "assets/images/animals/Cow.jpeg",
// //       "audio" : "assets/audio/animals/Cow.mp3"
// //     },
// //     {
// //       "english" : "Camel",
// //       "arabic" : "جمل",
// //       "image" : "assets/images/animals/Camel.jpeg",
// //       "audio" : "assets/audio/animals/Camel.mp3"
// //     },
// //     {
// //       "english" : "Horse",
// //       "arabic" : "حصان",
// //       "image" : "assets/images/animals/Horse.jpeg",
// //       "audio" : "assets/audio/animals/Horse.mp3"
// //     },
// //     {
// //       "english" : "Monkey",
// //       "arabic" : "قرد",
// //       "image" : "assets/images/animals/Monkey.jpeg",
// //       "audio" : "assets/audio/animals/Monkey.mp3"
// //     },
// //     {
// //       "english" : "Giraffe",
// //       "arabic" : "زرافة",
// //       "image" : "assets/images/animals/Giraffe.jpeg",
// //       "audio" : "assets/audio/animals/Giraffe.mp3"
// //     },
// //     {
// //       "english" : "Elephant",
// //       "arabic" : "فيل",
// //       "image" : "assets/images/animals/Elephant.jpeg",
// //       "audio" : "assets/audio/animals/Elephant.mp3"
// //     },
// //     {
// //       "english" : "Red",
// //       "arabic" : "أحمر",
// //       "color" : "Colors.red",
// //       "audio" : "assets/audio/colors/Red.mp3"
// //     },
// //     {
// //       "english" : "Blue",
// //       "arabic" : "أزرق",
// //       "color" : "Colors.blue",
// //       "audio" : "assets/audio/colors/Blue.mp3"
// //     },
// //     {
// //       "english" : "Yellow",
// //       "arabic" : "أصفر",
// //       "color" : "Colors.yellow",
// //       "audio" : "assets/audio/colors/Yellow.mp3"
// //     },
// //     {
// //       "english" : "Green",
// //       "arabic" : "أخضر",
// //       "color" : "Colors.green",
// //       "audio" : "assets/audio/colors/Green.mp3"
// //     },
// //     {
// //       "english" : "Black",
// //       "arabic" : "أسود",
// //       "color" : "Colors.black",
// //       "audio" : "assets/audio/colors/Black.mp3"
// //     },
// //     {
// //       "english" : "White",
// //       "arabic" : "أبيض",
// //       "color" : "Colors.white",
// //       "audio" : "assets/audio/colors/White.mp3"
// //     },
// //     {
// //       "english" : "Brown",
// //       "arabic" : "بني",
// //       "color" : "Colors.brown",
// //       "audio" : "assets/audio/colors/Brown.mp3"
// //     },
// //     {
// //       "english" : "Orange",
// //       "arabic" : "برتقالي",
// //       "color" : "Colors.orange",
// //       "audio" : "assets/audio/colors/Orange.mp3"
// //     },
// //     {
// //       "english" : "Pink",
// //       "arabic" : "وردي",
// //       "color" : "Colors.pink",
// //       "audio" : "assets/audio/colors/Pink.mp3"
// //     },
// //     {
// //       "english" : "Purple",
// //       "arabic" : "بنفسجي",
// //       "color" : 'Colors.purple',
// //       "audio" : "assets/audio/colors/Purple.mp3"
      
// //     },
// //     {
// //       "english": "Apple",
// //       "arabic": "تفاحة",
// //       "image": "assets/images/fruits/apple.jpeg",
// //       "audio": "assets/audio/fruits/apple.mp3"
// //     },
// //     {
// //       "english": "Banana",
// //       "arabic": "موز",
// //       "image": "assets/images/fruits/banana.jpeg",
// //       "audio": "assets/audio/fruits/banana.mp3"
// //     },
// //     {
// //       "english": "Orange",
// //       "arabic": "برتقال",
// //       "image": "assets/images/fruits/orange.jpeg",
// //       "audio": "assets/audio/fruits/orange.mp3"
// //     },
// //     {
// //       "english": "Grapes",
// //       "arabic": "عنب",
// //       "image": "assets/images/fruits/grapes.jpeg",
// //       "audio": "assets/audio/fruits/grapes.mp3"
// //     },
// //     {
// //       "english": "Mango",
// //       "arabic": "مانجو",
// //       "image": "assets/images/fruits/mango.jpeg",
// //       "audio": "assets/audio/fruits/mango.mp3"
// //     },
// //     {
// //       "english": "Pineapple",
// //       "arabic": "أناناس",
// //       "image": "assets/images/fruits/pineapple.jpeg",
// //       "audio": "assets/audio/fruits/pineapple.mp3"
// //     },
// //     {
// //       "english": "Strawberry",
// //       "arabic": "فراولة",
// //       "image": "assets/images/fruits/strawberry.jpeg",
// //       "audio": "assets/audio/fruits/strawberry.mp3"
// //     },
// //     {
// //       "english": "Watermelon",
// //       "arabic": "بطيخ",
// //       "image": "assets/images/fruits/watermelon.jpeg",
// //       "audio": "assets/audio/fruits/watermelon.mp3"
// //     },
// //     {
// //       "english": "Kiwi",
// //       "arabic": "كيوي",
// //       "image": "assets/images/fruits/kiwi.jpeg",
// //       "audio": "assets/audio/fruits/kiwi.mp3"
// //     },
// //     {
// //       "english": "Lemon",
// //       "arabic": "ليمون",
// //       "image": "assets/images/fruits/lemon.jpeg",
// //       "audio": "assets/audio/fruits/lemon.mp3"

// //     },
// //     {
// //     "number" : "1",
// //     "english": "One",
// //     "arabic": "واحد",
// //     "audio": "assets/audio/numbers/One.mp3"
// //   },
// //   {
// //     "number" : "2",
// //     "english": "Two",
// //     "arabic": "اثنان",
// //     "audio": "assets/audio/numbers/Two.mp3"
// //   },
// //   {
// //     "number" : "3",
// //     "english": "Three", 
// //     "arabic": "ثلاثة",
// //     "audio": "assets/audio/numbers/Three.mp3"
// //   },
// //   {
// //     "number" : "4",
// //     "english": "Four", 
// //     "arabic": "أربعة",
// //     "audio": "assets/audio/numbers/Four.mp3"
// //   },
// //   {
// //     "number" : "5",
// //     "english": "Five", 
// //     "arabic": "خمسة",
// //     "audio": "assets/audio/numbers/Five.mp3"
// //   },
// //   {
// //     "number" : "6",
// //     "english": "Six", 
// //     "arabic": "ستة",
// //     "audio": "assets/audio/numbers/Six.mp3"
// //   },
// //   {
// //     "number" : "7",
// //     "english": "Seven", 
// //     "arabic": "سبعة",
// //     "audio": "assets/audio/numbers/Seven.mp3"
// //   },
// //   {
// //     "number" : "8",
// //     "english": "Eight", 
// //     "arabic": "ثمانية",
// //     "audio": "assets/audio/numbers/Eight.mp3"
// //   },
// //   {
// //     "number" : "9",
// //     "english": "Nine", 
// //     "arabic": "تسعة",
// //     "audio": "assets/audio/numbers/Nine.mp3"
// //   },
// //   {
// //     "number" : "10",
// //     "english": "Ten", 
// //     "arabic": "عشرة",
// //     "audio": "assets/audio/numbers/Ten.mp3"
// //   },
// //   {
// //     "number" : "11",
// //     "english": "Eleven", 
// //     "arabic": "أحد عشر",
// //     "audio": "assets/audio/numbers/Eleven.mp3"
// //   },
// //   {
// //     "number" : "12",
// //     "english": "Twelve", 
// //     "arabic": "اثنا عشر",
// //     "audio": "assets/audio/numbers/Twelve.mp3"
// //   },
// //   {
// //     "number" : "13",
// //     "english": "Thirteen", 
// //     "arabic": "ثلاثة عشر",
// //     "audio": "assets/audio/numbers/Thirteen.mp3"
// //   },
// //   {
// //     "number" : "14",
// //     "english": "Fourteen", 
// //     "arabic": "أربعة عشر",
// //     "audio": "assets/audio/numbers/Fourteen.mp3"
// //   },
// //   {
// //     "number" : "15",
// //     "english": "Fifteen", 
// //     "arabic": "خمسة عشر",
// //     "audio": "assets/audio/numbers/Fifteen.mp3"
// //   },
// //   {
// //     "number" : "16",
// //     "english": "Sixteen", 
// //     "arabic": "ستة عشر",
// //     "audio": "assets/audio/numbers/Sixteen.mp3"
// //   },
// //   {
// //     "number" : "17",
// //     "english": "Seventeen", 
// //     "arabic": "سبعة عشر",
// //     "audio": "assets/audio/numbers/Seventeen.mp3"
// //   },
// //   {
// //     "number" : "18",
// //     "english": "Eighteen", 
// //     "arabic": "ثمانية عشر",
// //     "audio": "assets/audio/numbers/Eighteen.mp3"
// //   },
// //   {
// //     "number" : "19",
// //     "english": "Nineteen", 
// //     "arabic": "تسعة عشر",
// //     "audio": "assets/audio/numbers/Nineteen.mp3"
// //   },
// //   {
// //     "number" : "20",
// //     "english": "Twenty", 
// //     "arabic": "عشرون",
// //     "audio": "assets/audio/numbers/Twenty.mp3"
// //   },
// // ] ;

//   List<Map<dynamic,dynamic>> favorites = [];
//   AudioPlayer player = AudioPlayer();
//   @override
//   void initState() {
//     super.initState();
//     loadFavorites();
//   }

//   void loadFavorites() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     List<dynamic> favList = prefs.getStringList('favorites') ?? [];
//      try {
//         favorites = favList
//         .map((e) => Map<dynamic, dynamic>.from(jsonDecode(e)))
//         .toList();
//      }catch(e){
//       print(e);
//      }
     
//     setState(() {
      
//     });
//   }

//   void removeFavorite(int index) async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   String itemJson = jsonEncode(favorites[index]);
//   favorites.removeAt(index);
//   List<String> favList = favorites.map((e) => jsonEncode(e)).toList();
//   await prefs.setStringList('favorites', favList);
//   setState(() {});
//   }


//   void playSound(String path) {
//     player.play(AssetSource(path.replaceAll("assets/", "")));
//   }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Favorites',style: TextStyle(fontSize: 20, color: Colors.white)),
//         backgroundColor: Colors.blue,
//       ),
//       body: ListView.builder(
//         itemCount: favorites.length,
//         itemBuilder: (context, index) {
//           final item = favorites[index];
//           Widget leadingWidget ;

//           if(item.containsKey('image')){
//             leadingWidget = Image.asset(
//               item["image"]!,
//               width: 50,
//               height: 50,
//               fit: BoxFit.cover,
//             );
//           }else if(item.containsKey('color')){
//             leadingWidget = Container(
//             color: Color(int.parse(item["color"]!)),
//             width: 50, 
//             height: 50,
//             );
//           }else {
//             leadingWidget = CircleAvatar(
//               child: Text(item['number']!, style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),),
//               backgroundColor: Colors.purple,
//             );
//           }
    
//           return Card(
//             margin: EdgeInsets.symmetric(vertical: 8.0),
//             elevation: 8,
//             color: Colors.white70,
//             child: ListTile(
//               leading: leadingWidget,
//               title: Text(
//                 '${item["english"]!}',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               subtitle: Text(
//                 '${item["arabic"]!}',
//                 style: TextStyle(fontSize: 16, color: Colors.grey[700]),
//               ),
//               trailing: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                 // زر الصوت 🔊
//                   IconButton(
//                     icon: Icon(Icons.volume_up),
//                     onPressed: () {
//                       playSound(item["audio"]!);
//                     },
//                   ),
//                   IconButton(
//                     icon: Icon(
//                       Icons.delete, color: Colors.red,
//                     ),
//                     onPressed: () => removeFavorite(index)
//                   )
//                 ],
//               ),
//               onTap: () {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text("You selected: ${item["english"]}"))
//                 );
//               },
//             ),
//           );
//       }),
//     ) ;
//   }
// }



import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Favorites extends StatefulWidget {
  const Favorites({super.key});

  @override
  State<Favorites> createState() => _FavoritesState();
}

class _FavoritesState extends State<Favorites> {
  List<Map<String, dynamic>> favorites = [];
  AudioPlayer player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  void loadFavorites() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> favList = prefs.getStringList('favorites') ?? [];



    setState(() {
      favorites = favList
          .map((e) => Map<String, dynamic>.from(jsonDecode(e)))
          .toList();
    });
  }

  void removeFavorite(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    favorites.removeAt(index);

    List<String> favList =
        favorites.map((e) => jsonEncode(e)).toList();

    await prefs.setStringList('favorites', favList);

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
          image: AssetImage("assets/images/background.jpeg"),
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
            'Favorites',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      backgroundColor: Colors.transparent,
      body: ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final item = favorites[index];
          Widget leadingWidget ;

          if(item.containsKey('image')){
            leadingWidget = Image.asset(
              item["image"]!,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            );
          }else if(item.containsKey('color')){
            leadingWidget = Container(
            color: Color(int.parse(item["color"]!)),
            width: 50, 
            height: 50,
            );
          }else {
            leadingWidget = CircleAvatar(
              child: Text(item['number']!, style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),),
              backgroundColor: Colors.purple,
            );
          }
    
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8.0),
            elevation: 8,
            color: Colors.white70,
            child: ListTile(
              leading: leadingWidget,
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
                      Icons.delete, color: Colors.red,
                    ),
                    onPressed: () => removeFavorite(index)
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
      }),
    ) 
    );
  }
}