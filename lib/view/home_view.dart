import 'package:celebrare_assignment/constants.dart';
import 'package:celebrare_assignment/view_model/font_style_provider.dart';
import 'package:celebrare_assignment/view_model/history_provider.dart';
import 'package:celebrare_assignment/widgets/custom_dialog.dart';
import 'package:celebrare_assignment/widgets/undo_redo_button.dart';
import 'package:floating_draggable_widget/floating_draggable_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final fontStyleProvider = context.read<FontStyleProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: FloatingDraggableWidget(
        floatingWidgetWidth: screenWidth / 2,
        floatingWidgetHeight: 200,
        dx: 150,
        dy: 150,
        disableBounceAnimation: true,

        floatingWidget: Consumer<FontStyleProvider>(
          builder: (context, fontStyle, child) {
            return Text(
              fontStyle.text,
              textAlign: fontStyle.textAlign,
              style: GoogleFonts.getFont(
                fontStyle.family,
                fontSize: fontStyle.fontSize,
                fontWeight: fontStyle.fontWeight,
                decoration: fontStyle.underLine,
                fontStyle: fontStyle.fontStyle,
              ),
            );
          },
        ),
        mainScreenWidget: Column(
          children: [
            Container(
              height: 80,
              color: Colors.white,

              child: Consumer<HistoryProvider>(
                builder: (context, history, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      UndoRedoButton(
                        name: "Undo",
                        onPressed: history.canUndo ? history.undo : null,
                        icon: Icons.undo,
                      ),
                      SizedBox(width: 30),
                      UndoRedoButton(
                        name: "Redo",
                        onPressed: history.canRedo ? history.redo : null,
                        icon: Icons.redo,
                      ),
                    ],
                  );
                },
              ),
            ),
            Divider(height: 5, thickness: 2, color: Colors.black54),
            Expanded(child: Container(color: Colors.grey.shade400)),
            Divider(height: 5, thickness: 2, color: Colors.black54),
            _buildToolBar(context, fontStyleProvider),
            Divider(height: 5, thickness: 2, color: Colors.black54),
            Container(
              height: 80,
              color: Colors.white,
              child: Center(
                child: ElevatedButton(
                  onPressed: () {
                    final textController = TextEditingController(
                      text: fontStyleProvider.text,
                    );
                    CustomDialog().showTextEditDialog(context, textController);
                  },
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(135, 45),
                    alignment: Alignment.center,
                    backgroundColor: Colors.grey.shade300,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.text_fields, color: Colors.black87, size: 23),
                      Text(
                        "Add Text",
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolBar(
    BuildContext context,
    FontStyleProvider fontStyleProvider,
  ) {
    return Container(
      height: 80,
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildFontFamilyDropDown(context),
          _buildFontSizeButton(context, fontStyleProvider),
          _buildFontStyleRow(context, fontStyleProvider),
        ],
      ),
    );
  }

  Widget _buildFontFamilyDropDown(BuildContext context) {
    return Consumer<FontStyleProvider>(
      builder: (context, fontStyle, child) {
        return DropdownButton<String>(
          value: fontStyle.family,
          menuMaxHeight: 400,
          alignment: Alignment.centerLeft,
          style: TextStyle(
            fontSize: 15,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),

          onChanged: (String? newFont) {
            if (newFont != null) {
              context.read<FontStyleProvider>().changeFontFamily(newFont);
            }
          },
          items: googleFontFamilies.map<DropdownMenuItem<String>>((font) {
            return DropdownMenuItem<String>(value: font, child: Text(font));
          }).toList(),
        );
      },
    );
  }

  Widget _buildFontSizeButton(
    BuildContext context,
    FontStyleProvider fontStyleProvider,
  ) {
    return Card(
      elevation: 2,
      color: Colors.white,
      child: Container(
        width: 90,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white70,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GestureDetector(
              onTap: () {
                if (fontStyleProvider.fontSize > 1) {
                  fontStyleProvider.changeFontSize(false);
                }
              },
              child: Icon(Icons.remove, color: Colors.black, size: 20),
            ),
            Consumer<FontStyleProvider>(
              builder: (context, fontSize, child) {
                return Text(
                  fontSize.fontSize.toStringAsFixed(0).toString(),
                  style: TextStyle(fontSize: 15),
                );
              },
            ),

            GestureDetector(
              onTap: () {
                fontStyleProvider.changeFontSize(true);
              },
              child: Icon(Icons.add, color: Colors.black, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFontStyleRow(
    BuildContext context,
    FontStyleProvider fontStyleRead,
  ) {
    return Consumer<FontStyleProvider>(
      builder: (context, fontStyleWatch, child) {
        return Container(
          width: 120,
          height: 40,
          decoration: BoxDecoration(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () {
                  fontStyleRead.toggleBold();
                },
                child: Icon(
                  Icons.format_bold,
                  color: fontStyleWatch.isBold ? Colors.black : Colors.black45,
                  size: fontStyleWatch.isBold ? 28 : 22,
                ),
              ),
              GestureDetector(
                onTap: () {
                  fontStyleRead.toggleItalic();
                },
                child: Icon(
                  Icons.format_italic,
                  color: fontStyleWatch.isItalic
                      ? Colors.black
                      : Colors.black45,
                  size: fontStyleWatch.isItalic ? 28 : 22,
                ),
              ),
              GestureDetector(
                onTap: () {
                  fontStyleRead.toggleTextAlign();
                },
                child: Icon(
                  fontStyleWatch.isJustify
                      ? Icons.format_align_justify
                      : Icons.format_align_center,
                  color: Colors.black,
                  size: fontStyleWatch.isJustify ? 27 : 21,
                ),
              ),
              GestureDetector(
                onTap: () {
                  fontStyleRead.toggleUnderLine();
                },
                child: Icon(
                  Icons.format_underline,
                  color: fontStyleWatch.isUnderLine
                      ? Colors.black
                      : Colors.black45,
                  size: fontStyleWatch.isUnderLine ? 28 : 22,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
