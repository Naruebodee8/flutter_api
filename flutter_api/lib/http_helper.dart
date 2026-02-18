import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class HttpHelper {
  // 1. วาง API Key ที่ได้มาตรงนี้
  final String urlKey = 'b6b3d917837e5dd44a1a8fa1432d41fb'; 
  // 2. URL สำหรับดึงข้อมูลหนังที่กำลังฉาย (Now Playing)
  final String urlBase = 'https://api.themoviedb.org/3/movie/now_playing?api_key=';

  Future<List?> getMovies() async {
    final String query = urlBase + urlKey;
    
    // เรียกใช้ API
    http.Response result = await http.get(Uri.parse(query));

    if (result.statusCode == HttpStatus.ok) {
      final jsonResponse = json.decode(result.body);
      final moviesMap = jsonResponse['results'];
      return moviesMap; // คืนค่าเป็น List ของหนัง
    } else {
      return null;
    }
  }
}