import 'package:flutter/material.dart';
import 'package:gezenti_app/screens/add_place_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Gezenti"),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: 3, // Şimdilik 3 tane örnek mekan görünsün
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            child: Column(
              children: [
                // İnternetten rastgele bir manzara fotoğrafı
                Image.network(
                  'https://picsum.photos/seed/${index + 50}/400/200',
                ),
                ListTile(
                  title: Text("Örnek Mekan Adı ${index + 1}"),
                  subtitle: Text(
                    "Burası harika bir yer, mutlaka görmelisiniz!",
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Bu kod seni AddPlaceScreen sayfasına götürür
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddPlaceScreen()),
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }
}
