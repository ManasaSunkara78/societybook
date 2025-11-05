import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:societybook/controller/notice_controller.dart';


import 'update_notice_page.dart';

class NoticeBoardPage extends StatelessWidget {
 // final NoticeController controller = Get.put(NoticeController());

  NoticeBoardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notice Board")),
      body:
       GetBuilder<NoticeController>(
        builder: (controller) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.notices.isEmpty) {
            return const Center(child: Text("No notices available"));
          }

          return Center(
            child: Container(
              width:300,
              height:600,
               padding: EdgeInsets.all(20),
            decoration:BoxDecoration(
              color:Colors.white,
              borderRadius:BorderRadius.circular(15),
               ),
              child: RefreshIndicator(
                onRefresh: controller.fetchNotices,
                child: ListView.builder(
                  itemCount: controller.notices.length,
                  itemBuilder: (context, index) {
                    final notice = controller.notices[index];
                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile(
                        title: Text(
                          notice.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(notice.description),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () {
                                Get.to(() => UpdateNoticePage(notice: notice));
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                Get.defaultDialog(
                                  title: "Delete Notice",
                                  middleText:
                                      "Are you sure you want to delete this notice?",
                                  confirm: TextButton(
                                    onPressed: () {
                                      controller.deleteNotice(notice.id!);
              
                                      Get.back();
                                      Get.snackbar(
                                        "Deleted",
                                        "Notice deleted successfully!",
                                        snackPosition: SnackPosition.TOP,
                                        backgroundColor: Colors.green.withOpacity(
                                          0.2,
                                        ),
                                        colorText: Colors.black,
                                      );
                                    },
                                    child: const Text(
                                      "Yes",
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                  cancel: TextButton(
                                    onPressed: () => Get.back(),
                                    child: const Text("No"),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
       backgroundColor: Colors.grey,
    );
  }
}
