import 'package:flutter/material.dart';

class MovieDetail extends StatelessWidget {
  final dynamic movie; // รับข้อมูลหนังจากหน้าที่แล้ว
  final String imgPath = 'https://image.tmdb.org/t/p/w500/'; // ใช้รูปขนาดใหญ่ขึ้น

  const MovieDetail(this.movie, {super.key});

  @override
  Widget build(BuildContext context) {
    String path = (movie['poster_path'] != null) 
        ? imgPath + movie['poster_path'] 
        : 'https://images.freeimages.com/images/large-previews/5eb/movie-clapboard-1184339.jpg';

    return Scaffold(
      appBar: AppBar(title: Text(movie['title'])),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                child: Image.network(path),
              ),
              Container(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: Text(movie['overview']), // เรื่องย่อจาก API
              ),
            ],
          ),
        ),
      ),
    );
  }
}