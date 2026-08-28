import 'package:app_bocks/Components/BookCardNew.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Controller/BookController.dart';
import 'package:app_bocks/Pages/BookDetails/BookDetails.dart';
import 'package:google_fonts/google_fonts.dart';

class PageSearch extends StatefulWidget {
  const PageSearch({Key? key}) : super(key: key);

  @override
  _PageSearchState createState() => _PageSearchState();
}

class _PageSearchState extends State<PageSearch> {
  String selectedCategory = 'الكل'; // متغير لتتبع الفئة المختارة

  @override
  Widget build(BuildContext context) {
    BookController bookController = Get.put(BookController());

    TextEditingController searchController = TextEditingController();
    
    searchController.addListener(() {
      bookController.searchBook(searchController.text);
    });

    return WillPopScope(
      onWillPop: () async {
      bookController.getAllBooks(); // إعادة تعيين الفلاتر والبحث عند العودة
      return true;
    },
      child: Scaffold(
        body: Column(
          children: [
            // صندوق البحث
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: 'Search for a book...',
                  hintStyle: TextStyle(color: Colors.grey[600]),
                  filled: true,
                  fillColor: Colors.grey[200],
                  prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                  contentPadding: EdgeInsets.symmetric(vertical: 15.0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide(
                      color: Colors.orange, // لون الخط عند التركيز
                      width: 2.0,
                    ),
                  ),
                ),
                style: TextStyle(fontSize: 16.0),
              ),
            ),
      
            // فلاتر الفئات
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterChip('الكل', () {
                      setState(() {
                        selectedCategory = 'الكل';
                        searchController.clear();
                      });
                      bookController.getAllBooks();
                    }),
      
                    SizedBox(width: 17),
      
                    _buildFilterChip('كتب السفر', () {
                      setState(() {
                        selectedCategory = 'كتب السفر';
                      });
                      bookController.getBooksByCategory('Travel');
                    }),
      
                    SizedBox(width: 17),
      
                    _buildFilterChip('كتب الفانتازيا', () {
                      setState(() {
                        selectedCategory = 'كتب الفانتازيا';
                      });
                      bookController.getBooksByCategory('Fantasy');
                    }),
      
                    SizedBox(width: 17),
      
                    _buildFilterChip('كتب قصص', () {
                      setState(() {
                        selectedCategory = 'كتب قصص';
                      });
                      bookController.getBooksByCategory('Love Story');
                    }),
                  ],
                ),
              ),
            ),
           SizedBox(height: 10,),
            // عرض الكتب في شبكة
            Expanded(
              child: Obx(() {
                if (bookController.isFetching.value) {
                  return Center(child: CircularProgressIndicator());
                }
                if (bookController.filteredBooks.isEmpty) {
        return Center(
          child: Text(
            'لا توجد كتب متاحة',
            style: GoogleFonts.cairo(fontSize: 18),
          ),
        );
      }
      
                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: bookController.filteredBooks.length,
                  itemBuilder: (context, index) {
                    final book = bookController.filteredBooks[index];
                    return BookCardNew(
                      title: book.title!,
                      coverUrl: book.coverUrl!,
                      ontap: () {
                        Get.to(BookDetails(book: book));
                      },
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  // دالة لإنشاء FilterChip لكل فئة
  Widget _buildFilterChip(String label, VoidCallback onSelected) {
    return FilterChip(
      label: Text(
        label,
        style: GoogleFonts.cairo(
          color: selectedCategory == label ? Colors.white : Colors.black87,
        ),
      ),
      selected: selectedCategory == label,
      backgroundColor: Colors.white,
      selectedColor: Colors.orange,
      onSelected: (_) => onSelected(),
      labelStyle: TextStyle(
        fontWeight: FontWeight.bold,
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
    );
  }
}
