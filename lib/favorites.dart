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
                // زر الصوت 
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