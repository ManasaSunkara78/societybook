import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:societybook/controller/notice_controller.dart';

import '../model/notice_model.dart';

class UpdateNoticePage extends StatelessWidget {
  final Notice notice;
  final NoticeController controller = Get.find();

  UpdateNoticePage({super.key, required this.notice});

  final titleController = TextEditingController();
  final contentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    titleController.text = notice.title;
    contentController.text = notice.description;

    return Scaffold(
      appBar: AppBar(title: const Text("Update Notice")),
      body: Center(
        child: Container(
          width: 300,
          height: 600,
           padding: EdgeInsets.all(20),
            decoration:BoxDecoration(
              color:Colors.white,
              borderRadius:BorderRadius.circular(15),
               ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: GetBuilder<NoticeController>(
              builder: (ctrl) {
                bool isUrgent = notice.isUrgent;

                return ListView(
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(labelText: "Title"),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: contentController,
                      decoration:
                          const InputDecoration(labelText: "Content"),
                      maxLines: 3,
                    ),
                    SwitchListTile(
                      title: const Text("Mark as Urgent"),
                      value: isUrgent,
                      onChanged: (v) {
                        isUrgent = v;
                        ctrl.update();
                      },
                    ),
                    const SizedBox(height: 20),

                    // 🔸 Update Button
                    ElevatedButton(
                      onPressed: () async {
                        // 🟡 Show loading snackbar
                        

                        final updated = Notice(
                          title: titleController.text,
                          description: contentController.text,
                          isUrgent: isUrgent,
                        );

                        await controller.updateNotice(notice.id!, updated);

                        // ✅ Show success snackbar
                       

                        Get.back();
                         Get.snackbar(
                          "Success",
                          "Notice updated successfully!",
                          snackPosition: SnackPosition.TOP,
                          backgroundColor: Colors.green.withOpacity(0.2),
                          colorText: Colors.black,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orangeAccent,
                      ),
                      child: const Text("Update Notice"),
                    ),
                    const SizedBox(height: 10),

      
                    
          
                      
                  
                  ],
                );
              },
            ),
          ),
        ),
      ),
       backgroundColor: Colors.grey,
    );
  }
}
