import 'package:app_bocks/Components/BookTile-for-gridview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Controller/BookController.dart';
import 'package:app_bocks/Pages/BookDetails/BookDetails.dart';
import 'package:google_fonts/google_fonts.dart';

class FavoriteBooksPage extends StatelessWidget {
  final BookController bookController = Get.put(BookController());

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "الكتب المفضلة",
            style: GoogleFonts.cairo(
              fontSize: 25,
            ),
          ),
        ),
        body: Obx(
          () => ListView.builder(
            itemCount: bookController.favoriteBooks.length,
            itemBuilder: (context, index) {
              var book = bookController.favoriteBooks[index];
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // صورة الكتاب
                    GestureDetector(
                      onTap: () {
                        Get.to(() => BookDetails(book: book));
                      },
                      child: Container(
                        width: 120, // عرض ثابت للصورة
                        height: 180, // ارتفاع ثابت للصورة
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(book.coverUrl!),
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(width: 10), // مسافة بين الصورة والمحتوى
                    // تفاصيل الكتاب
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Get.to(() => BookDetails(book: book));
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title!,
                              style: GoogleFonts.cairo(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text("المؤلف: ${book.author!}"),
                            Text("السعر: ${book.price!}"),
                            
                          ],
                        ),
                      ),
                    ),
                    // زر الحذف
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        bool confirmed = await showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text('تأكيد'),
                            content: Text('هل تريد حذف هذا الكتاب من المفضلة؟'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(false),
                                child: Text('إلغاء'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(true),
                                child: Text('حذف'),
                              ),
                            ],
                          ),
                        );
                        if (confirmed) {
                          bookController.removeFavoriteBook(book);
                        }
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
