import 'package:flutter/material.dart';

class AddPlaceScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Yeni Mekan Ekle")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Fotoğraf ekleme simgesi için gri bir kutu
            Container(
              height: 150,
              width: double.infinity,
              color: Colors.grey[300],
              child: Icon(Icons.camera_alt, size: 50, color: Colors.grey[700]),
            ),
            SizedBox(height: 20),
            // Mekan Adı kutusu
            TextField(
              decoration: InputDecoration(
                labelText: "Mekan Adı",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            // Gezi notları için geniş kutu
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Gezin hakkında notlar",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            // Kaydet Butonu (Uğur burayı bağlayacak)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  print("Kaydete basıldı - Uğur SQLite kodlarını buraya yazacak");
                }, 
                child: Text("KAYDET"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
              ),
            ),
          ],
        ),
      ),
    );
  }
}