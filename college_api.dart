import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/college_post.dart';

class CollegeApi {
  // Official app domain selected by the college. The WordPress REST API
  // must be enabled and reachable on this domain before production release.
  static const String baseUrl = 'https://ssmkeshpur.ac.in';

  static Future<List<CollegePost>> latestNotices({int limit = 20}) async {
    final uri = Uri.parse('$baseUrl/wp-json/wp/v2/posts?per_page=$limit&orderby=date&order=desc');
    final response = await http.get(uri, headers: {'Accept': 'application/json'});
    if (response.statusCode != 200) {
      throw Exception('Notice service returned ${response.statusCode}');
    }
    final decoded = jsonDecode(response.body);
    if (decoded is! List) throw Exception('Unexpected notice response');
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(CollegePost.fromJson)
        .toList();
  }
}
