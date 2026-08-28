import 'package:app_bocks/admin-novels/controller-novels/controller-pdf.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:app_bocks/Controller/PdfController.dart';

class NovelPage extends StatelessWidget {
  final String bookUrl;
  const NovelPage({super.key, required this.bookUrl});

  @override
  Widget build(BuildContext context) {
    PdfNovelController pdfnovelController = Get.put(PdfNovelController());

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        title: Text("Novel title"),
        centerTitle: true,
      ),
      body: Obx(() {
        return pdfnovelController.isLoading.value
            ? Center(
                child: CircularProgressIndicator(),
              )
            : SfPdfViewer.network(
                bookUrl,
                key: pdfnovelController.pdfViewerKey,
                initialZoomLevel: pdfnovelController.zoomLevel.value,
                pageLayoutMode: PdfPageLayoutMode.single, // عرض كل صفحة بشكل منفصل
              );
      }),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              pdfnovelController.pdfViewerKey.currentState?.openBookmarkView();
            },
            child: Icon(Icons.bookmark),
          ),
          SizedBox(height: 10),
          Obx(() {
            return FloatingActionButton(
              onPressed: () async {
                if (!pdfnovelController.isLoading.value) {
                  await pdfnovelController.extractTextFromPdf(bookUrl);
                  if (pdfnovelController.currentText.value.isNotEmpty) {
                    pdfnovelController.toggleSpeaking();
                  } else {
                    Get.snackbar("Error", "Failed to extract text from the PDF.");
                  }
                }
              },
              child: pdfnovelController.isLoading.value
                  ? CircularProgressIndicator(color: Colors.white)
                  : Icon(pdfnovelController.isSpeaking.value ? Icons.pause : Icons.play_arrow),
            );
          }),
        ],
      ),
    );
  }
}
