import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Kullanıcı klavyeyi açtığında ekran daralıp hata vermesin diye SingleChildScrollView kullanıyoruz
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Başlık
              const Text(
                "Kayıt Ol",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 40),

              // Ad - Soyad Kutusu
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Ad Soyad",
                  labelStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // E-posta Kutusu
              TextFormField(
                decoration: InputDecoration(
                  labelText: "E-posta adresiniz",
                  labelStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Şifre Kutusu
              TextFormField(
                obscureText: true, // Şifreyi ** şeklinde gizler
                decoration: InputDecoration(
                  labelText: "Şifreniz",
                  labelStyle: const TextStyle(color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Kayıt Ol Butonu (İçi Hakan için boş)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    // HAKAN'IN KODLARI BURAYA GELECEK
                    print("Kayıt Ol butonuna tıklandı!");
                  },
                  child: const Text(
                    "Kayıt Ol",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Giriş Sayfasına Geri Dönüş Butonu
              TextButton(
                onPressed: () {
                  // Geldiği sayfaya (Login) geri dönmesini sağlar
                  Navigator.pop(context);
                },
                child: const Text(
                  "Zaten hesabın var mı? Giriş Yap",
                  style: TextStyle(color: Colors.blueAccent),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
