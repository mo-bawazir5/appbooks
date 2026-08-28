import 'package:app_bocks/Config/Colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BookCard extends StatelessWidget {
  final String coverUrl;
  final String title;
  final String author ;
  final VoidCallback ontap;

  const BookCard({
    Key? key,
    required this.coverUrl,
    required this.title,
    required this.author,
    required this.ontap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20 ),
      child: InkWell(
        onTap: ontap,
        child: SizedBox(
          height: 320, // زيادة الارتفاع
          width: 160,  // الحفاظ على العرض
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 240,  // تعديل ارتفاع الصورة
                decoration: BoxDecoration(
                 
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    coverUrl,
                    width: 160,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons.broken_image, size: 80);
                    },
                  ),
                ),
              ),
              SizedBox(height: 10),
             
              Text(
                title,
                textAlign: TextAlign.left,
                style: GoogleFonts.cairo(
              fontSize: 20,
              fontWeight : FontWeight.bold
              
            )
              ),
              Text(
                author, 
                textAlign: TextAlign.left,
                style: GoogleFonts.cairo(
              fontSize: 14, 
              color:Colors.black
            )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
