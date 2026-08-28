import 'package:app_bocks/Controller/PdfController.dart';
import 'package:app_bocks/Controller/themeController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class BookPage extends StatelessWidget {
  final String bookUrl;
  const BookPage({super.key, required this.bookUrl});
////////hereeeeeeeeeeeeeeeeeeeeeeeeee
  @override
  Widget build(BuildContext context) {
    PdfController pdfController = Get.put(PdfController());
    ThemeControllerr themeController = Get.put(ThemeControllerr());

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: Text("Book title"),
        centerTitle: true,
        actions: [
          Obx(() {
            return Switch(
              value: themeController.isDarkMode.value,
              onChanged: (value) {
                themeController.toggleTheme();
              },
            );
          }),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              pdfController.pdfViewerKey.currentState?.openBookmarkView();
            },
            child: Icon(Icons.bookmark),
          ),
          SizedBox(height: 10),
          Obx(() {
            return FloatingActionButton(
              onPressed: () async {
                if (!pdfController.isLoading.value) {
                  await pdfController.extractTextFromPdf(bookUrl);
                  if (pdfController.currentText.value.isNotEmpty) {
                    pdfController.toggleSpeaking();
                  } else {
                    Get.snackbar("Error", "Failed to extract text from the PDF.");
                  }
                }
              },
              child: pdfController.isLoading.value
                  ? CircularProgressIndicator(color: Colors.white)
                  : Icon(pdfController.isSpeaking.value ? Icons.pause : Icons.play_arrow),
            );
          }),
        ],
      ),
      body: Obx(() {
        return Stack(
          children: [
            SfPdfViewer.network(
              bookUrl,
              key: pdfController.pdfViewerKey,
              initialZoomLevel: pdfController.zoomLevel.value,
            ),
            pdfController.isLoading.value
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : SizedBox.shrink(),
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Column(
                children: [
                  Text("Zoom Level"),
                  Slider(
                    value: pdfController.zoomLevel.value,
                    min: 1,
                    max: 3,
                    divisions: 20,
                    label: pdfController.zoomLevel.value.toString(),
                    onChanged: (value) {
                      pdfController.setZoomLevel(value);
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
