import 'package:flutter/material.dart';
import 'http_helper.dart';
import 'movie_detail.dart';

class MovieList extends StatefulWidget {
  const MovieList({super.key});

  @override
  State<MovieList> createState() => _MovieListState();
}

class _MovieListState extends State<MovieList> {
  HttpHelper? helper;
  List? movies;
  final String iconBase = 'https://image.tmdb.org/t/p/w92/'; // Base URL สำหรับรูปภาพ

  @override
  void initState() {
    helper = HttpHelper();
    initialize(); // เรียกดึงข้อมูลเมื่อเปิดหน้าจอ
    super.initState();
  }

  Future initialize() async {
    movies = await helper?.getMovies();
    setState(() {
      movies = movies;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Movies')),
      body: ListView.builder(
        itemCount: (movies == null) ? 0 : movies!.length,
        itemBuilder: (BuildContext context, int position) {
      return ListTile(
        leading: Image.network(iconBase + movies![position]['poster_path']),
           title: Text(movies![position]['title']),
            subtitle: Text('Released: ${movies![position]['release_date']}'),
           onTap: () {
    // คำสั่งเปลี่ยนหน้าพร้อมส่งข้อมูลหนังไปด้วย
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MovieDetail(movies![position]),
      ),
    );
  },
);
        },
      ),
    );
  }
}