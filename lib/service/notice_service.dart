import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/notice_model.dart';

class NoticeService {
  final String baseUrl = "http://localhost:8080/api/notice";
  

  Future<http.Response> getAllNotices() async {
    return await http.get(Uri.parse('$baseUrl'));
  }

  Future<http.Response> getNoticeById(int id) async {
    return await http.get(Uri.parse('$baseUrl/$id'));
  }

  Future<http.Response> createNotice(Notice notice) async {
    return await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(notice.toJson()),
    );
  }
Future<http.Response> updateNotice(int id, Notice notice) async {
  return await http.put(
    Uri.parse('$baseUrl/$id'), // ✅ use the passed id, not notice.id
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode(notice.toJson()),
  );
}


  Future<http.Response> deleteNotice(int id) 
  async {
    return await http.delete(Uri.parse('$baseUrl/$id'));
  }
}