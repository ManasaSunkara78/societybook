import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:societybook/constants/button.dart';
import 'package:societybook/constants/textfield.dart';
import 'package:societybook/controller/notice_controller.dart';
import '../model/notice_model.dart';

class CreateNoticePage extends StatelessWidget {
  CreateNoticePage({super.key});

  final NoticeController controller = Get.find();
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  // 🔹 Normal bool instead of .obs
  bool isUrgent = false;

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      final notice = Notice(
        title: titleController.text,
        description: contentController.text,
        isUrgent: isUrgent,
      );

      await controller.createNotice(notice);

      // ✅ Go back to previous page
      Get.back();

      // ✅ Show success snackbar
      Get.snackbar(
        "Success",
        "Notice created successfully!",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withOpacity(0.2),
        colorText: Colors.black,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NoticeController>(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(title: const Text("Create Notice")),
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
                child: Form(
                  key: _formKey,
                  child: ListView(
                    children: [
                      TextFormField(
                        controller: titleController,
                        decoration: const InputDecoration(labelText: "Title"),
                      ),
                      
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: contentController,
                        decoration:
                            const InputDecoration(labelText: "Content"),
                        maxLines: 3,
                      ),
                      // ✅ Replaced Obx with Stateful behavior using GetBuilder
                      SwitchListTile(
                        title: const Text("Mark as Urgent"),
                        value: isUrgent,
                        onChanged: (v) {
                          isUrgent = v;
                          controller.update(); // rebuild using GetBuilder
                        },
                      ),
                      const SizedBox(height: 20),
                      // ElevatedButton(
                      //   onPressed: _submit,
                      //   style: ElevatedButton.styleFrom(
                      //     backgroundColor: Colors.orangeAccent,
                      //   ),
                      //   child: const Text("Create Notice"),
                      // ),
                      CommonButton(text: "Create Notice", color: Colors.deepOrange, onPressed: _submit)
                    ],
                  ),
                ),
              ),
            ),
          ),
           backgroundColor: Colors.grey,
        );
      },
    );
  }
}
