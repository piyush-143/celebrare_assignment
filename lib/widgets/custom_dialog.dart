import 'package:celebrare_assignment/view_model/font_style_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomDialog {
  void showTextEditDialog(
    BuildContext context,
    TextEditingController textController,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Center(child: Text("Edit Text")),
          titleTextStyle: TextStyle(fontSize: 18, color: Colors.black),
          titlePadding: EdgeInsets.symmetric(vertical: 10),
          content: TextField(controller: textController, autofocus: true),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          actionsPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          actions: [
            TextButton(
              child: Text("Cancel"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),

            TextButton(
              child: Text("Save"),
              onPressed: () {
                context.read<FontStyleProvider>().updateText(
                  textController.text,
                );
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
