import 'dart:convert';
import 'package:get/get.dart';
import '../model/notice_model.dart';
import '../service/notice_service.dart';

class NoticeController extends GetxController {
  final NoticeService _service = NoticeService();

  List<Notice> notices = [];
  bool isLoading = false;

  @override
  void onInit() {
    super.onInit();
    fetchNotices();
  }

  // 🔹 Fetch all notices
  Future<void> fetchNotices() async {
    isLoading = true;
    update(); // Refresh UI
    try {
      final response = await _service.getAllNotices();
      if (response.statusCode == 200) {
        final List jsonData = jsonDecode(response.body);
        notices = jsonData.map((e) => Notice.fromJson(e)).toList();
      }
    } catch (e) {
      print("Error fetching notices: $e");
    } finally {
      isLoading = false;
      update(); // Refresh UI again
    }
  }

  // 🔹 Create a new notice
  Future<void> createNotice(Notice notice) async {
    try {
      final response = await _service.createNotice(notice);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final createdNotice = Notice.fromJson(jsonDecode(response.body));
        notices.add(createdNotice);
        update();
      }
    } catch (e) {
      print("Error creating notice: $e");
    }
  }

  // 🔹 Update an existing notice
  Future<void> updateNotice(int id, Notice updatedNotice) async {
    try {
      final response = await _service.updateNotice(id, updatedNotice);
      if (response.statusCode == 200) {
        int index = notices.indexWhere((n) => n.id == id);
        if (index != -1) {
          notices[index] = updatedNotice;
          update();
        }
      }
    } catch (e) {
      print("Error updating notice: $e");
    }
  }

  // 🔹 Delete notice
  Future<void> deleteNotice(int id) async {
    try {
      final response = await _service.deleteNotice(id);
      if (response.statusCode == 200 || response.statusCode == 204) {
        notices.removeWhere((n) => n.id == id);
        update(); // Refresh UI after deletion
      }
    } catch (e) {
      print("Error deleting notice: $e");
    }
  }
}
