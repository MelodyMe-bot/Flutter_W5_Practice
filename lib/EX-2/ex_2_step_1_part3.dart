import 'package:flutter/material.dart';

class FavoriteCards extends StatefulWidget {
  const FavoriteCards({super.key});

  @override
  State<FavoriteCards> createState() => _FavoriteCardsState();
}

class _FavoriteCardsState extends State<FavoriteCards> {
  bool isFavorite = true;

  Color get buttonColor {
    return isFavorite ? Colors.red : Colors.grey;
  }

  IconData get buttonIcon {
    return isFavorite ? Icons.favorite : Icons.favorite_border;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(width: .5, color: Colors.grey)),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(10, 10, 10, 20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('title', style: TextStyle(color: Colors.red)),
                      SizedBox(height: 10),
                      Text('Descritpion'),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                  icon: Icon(buttonIcon, color: buttonColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


void main() => runApp(
  MaterialApp(
    home: Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Favorite cards"),
      ),
      body: Column(
        children: [
          FavoriteCards(),
          
          FavoriteCards(),
          FavoriteCards(),
        ],
      ),
    ),
  ),
);
