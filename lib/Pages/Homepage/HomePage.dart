import 'package:app_bocks/Components/BookCard.dart';
import 'package:app_bocks/Controller/BookController.dart';
import 'package:app_bocks/Controller/audioController.dart';
import 'package:app_bocks/Models/Data.dart';
import 'package:app_bocks/Pages/BookDetails/BookDetails.dart';
import 'package:app_bocks/Pages/Homepage/Page-search-books/page-search-books.dart';
import 'package:app_bocks/Pages/Homepage/Widgets/AppBar.dart';
import 'package:app_bocks/Pages/Homepage/Widgets/CategoryWidget.dart';
import 'package:app_bocks/Pages/Homepage/Widgets/MyInputeTextField.dart';
import 'package:app_bocks/Pages/Homepage/books-trending.dart';
import 'package:app_bocks/Pages/Homepage/favorites-books-page.dart';
import 'package:app_bocks/Pages/Homepage/library-books-page.dart';
import 'package:app_bocks/Pages/Homepage/sections-books/lovestory.dart';
import 'package:app_bocks/Pages/Homepage/sections-books/romance.dart';
import 'package:app_bocks/Pages/Homepage/sections-books/travel.dart';
import 'package:app_bocks/Pages/Homepage/settings-page.dart';
import 'package:app_bocks/Pages/WelcomePage/drawer.dart';
import 'package:app_bocks/admin-novels/controller-novels/controller-novel.dart';
import 'package:app_bocks/admin-novels/pages-novels.dart/NovelCard.dart';
import 'package:app_bocks/admin-novels/pages-novels.dart/NovelDetails/NovelDetails.dart';
import 'package:app_bocks/admin-novels/pages-novels.dart/showall-novels.dart';
import 'package:app_bocks/admin-voices/details-book-audio.dart';
import 'package:app_bocks/admin-voices/page-show-booksaudios.dart';
import 'package:app_bocks/podcsaat/controller-podcsat.dart';
import 'package:app_bocks/podcsaat/controller-radios.dart';
import 'package:app_bocks/podcsaat/detalils-podcsat.dart';
import 'package:app_bocks/podcsaat/page-show-radios.dart';
import 'package:app_bocks/podcsaat/show-all.dart';
import 'package:app_bocks/podcsaat/ssss.dart';
import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
 
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  
  int _selectedIndex = 0;
  final BookController bookController = Get.put(BookController());

  static List<Widget> _widgetOptions = <Widget>[
    HomeView(),
    LibraryPage(),
    FavoriteBooksPage(),
    PageSearch(),
    SettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Scaffold(
          appBar: 
            PreferredSize(
        preferredSize: Size.fromHeight(40), // Adjust height as needed
        child: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
             gradient: LinearGradient(
            colors: [
               Color(0xFFFF911A),Color(0xFFFF911A),
                         ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
            ),))),
        drawer:MyDrawer() ,
          body: AnimatedSwitcher(
            duration: Duration(milliseconds: 300),
            child: _widgetOptions.elementAt(_selectedIndex),
          ),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
             
            //  color:      Color(0xFFFF7C1C)
           
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30.0),
                topRight: Radius.circular(30.0),
              ),
              child: Container(
               decoration: BoxDecoration(
                      gradient: LinearGradient(
            colors: [
               Colors.white,
                     Colors.white
                         ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                  child: GNav(
                   // backgroundColor:Colors.orange.shade,
                    color: Colors.black,
                    activeColor: Color(0xFFFF911A),
                    tabBackgroundColor: Colors.black12,
                    
                    gap: 8,
                    padding: EdgeInsets.all(10),
                    tabs: [
                      GButton(
                        icon: Icons.home,
                        text: 'الرئيسيه',
                        textStyle: GoogleFonts.cairo(
                  fontSize: 16, // تعديل حجم النص
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // تعديل لون النص عند التفعيل
                ),
              
                      ),
                      GButton(
                        icon: EvaIcons.book,
                        text: 'المكتبه',
                        textStyle: GoogleFonts.cairo(
                  fontSize: 16, // تعديل حجم النص
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // تعديل لون النص عند التفعيل
                ),
              
                      ),
                      GButton(
                        icon: Icons.favorite,
                        text: 'المفضله',
                        textStyle: GoogleFonts.cairo(
                  fontSize: 16, // تعديل حجم النص
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // تعديل لون النص عند التفعيل
                ),
              
                      ),
                      GButton(
                        icon: EvaIcons.search,
                        text: 'البحث',
                      textStyle: GoogleFonts.cairo(
                  fontSize: 16, // تعديل حجم النص
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // تعديل لون النص عند التفعيل
                ),
                      ),
                    ],
                    selectedIndex: _selectedIndex,
                    onTabChange: _onItemTapped,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class HomeView extends StatelessWidget {  
  
  @override
  Widget build(BuildContext context) {
    final BookController bookController = Get.put(BookController());
    final AudioController audioController = Get.put(AudioController());
    final PodcastController podcastController = Get.put(PodcastController());
       final AdminRadioController radioController = Get.put(AdminRadioController());
         NovelController novelController = Get.put(NovelController());

    TextEditingController searchController = TextEditingController();
    

    searchController.addListener(() {
      bookController.searchBook(searchController.text);
    });
        var media = MediaQuery.of(context).size;

  
    return Scaffold(
        
      body: SingleChildScrollView(
        child: Stack(
          children :[
            Align(
                  child: Transform.scale(
                    scale: 1.5,
                    origin: Offset(0, media.width * 0.2),
                    child: Container(
                      width: media.width,
                      height: media.width,
                      decoration: BoxDecoration(
                         

                          gradient: LinearGradient(
            colors: [
               Color(0xFFFF911A),
                         Color(0xFFff721e),
                         ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        
                          borderRadius:
                              BorderRadius.circular(media.width * 0.5)
                              ),
                    ),
                  ),
                ),
            Column(
            children: [
                
              SizedBox(height: 40),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("الكتب المتداولة" , style: GoogleFonts.cairo(
                              fontSize: 25,
                            
                            ),), 
                          
                        InkWell(
                                onTap: () {
                                  Get.to(TrendingBooksPage());
                                },
                                child:Text("المزيد" ,
                                 style: GoogleFonts.cairo(
                              fontSize: 18,
                              color: Colors.black,
                              decoration: TextDecoration.underline
                            ),), 
                              ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                        
              //////section books trinding
                  Obx(() =>
                             CarouselSlider(
               options: CarouselOptions(
                          autoPlay: true,
                      //  aspectRatio: 1,
                      autoPlayAnimationDuration: Duration(milliseconds: 800),
                    // pauseAutoPlayOnTouch: true, ع الضغط يوقف الانميشن 
                          enlargeCenterPage: true,
                          viewportFraction: 0.5,
                          enlargeFactor: 0.4,
                          height: 300,
                          enlargeStrategy: CenterPageEnlargeStrategy.zoom,
                        ),
                        items: bookController.filteredBooks.map((e) {
                          return Builder(
                            builder: (BuildContext context) {
              return  BookCard(
                  title: e.title!,
                  coverUrl: e.coverUrl!, 
                  author: e.author!,
                  ontap: () { 
                    Get.to(BookDetails(
                           book: e, ));
                   },
                );
                             
                            },
                          );
                        }).toList(),
              ),
                            ),
              ///////end 
                 SizedBox(height: 50),
                        
                  // Book Audios Section
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                             Text("الكتب الصوتيه " , style: GoogleFonts.cairo(
                             fontSize: 25,
                               ),),
                            InkWell(
                              onTap: () {
                                Get.to(AllBookAudiosPage());
                              },
                              child: Text("المزيد" ,
                                 style: GoogleFonts.cairo(
                              fontSize: 18,
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                            
                            ),),
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      
                      Obx(
                        () {
                          if (bookController.filteredAudios.isEmpty) {
                            return Center(child: Text('No audios available'));
                          } else {
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: bookController.filteredAudios.map((audio) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 15),
                                    child: InkWell(
                                      onTap: () {
                                        Get.to(BookAudioDetailsPage(audio: audio));
                                      },
                                      child: Column(
                                        children: [
                                          Container(
                                            height: 200,
                                            width: 140,
                                           decoration: BoxDecoration(
                                              border: Border.all(color: Colors.grey),
                                              borderRadius: BorderRadius.circular(8.0),
                                              
                                            ),
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(8.0),
                                              child: Image.network(
                                                audio.coverUrl,
                                                height: 200,
                                                width: 140,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error, stackTrace) {
                                                  return Icon(Icons.broken_image, size: 100);
                                                },
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 5),
                                          Text(
                                            audio.title,
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 70),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                           Text("الروايات" , style: GoogleFonts.cairo(
                             fontSize: 25,
                               ),), 
                                InkWell(
                              onTap: () {
                                Get.to(TrendingNovelsPage());
                              },
                              child: Text("المزيد" ,
                                 style: GoogleFonts.cairo(
                              fontSize: 18,
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                            ),),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Obx(
                          () => Row(
                            children: novelController.filteredBooks
                                .map(
                                  (e) => NovelCard(
                                    title: e.title!,
                                    coverUrl: e.coverUrl!,
                                    author: e.author!,
                                    ontap: () {
                                      Get.to(NovelDetails(
                                        book: e,
                                      ));
                                    },
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                SizedBox(height: 20),

                 // قسم البودكاستات
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "الاستماع الى البودكسات",
                                style: GoogleFonts.cairo(
                                  fontSize: 25,
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  Get.to(AllPodcastsPage());
                                },
                                child: Text("المزيد" ,
                                 style: GoogleFonts.cairo(
                                  color: Colors.blue,
                              fontSize: 18,
                              decoration: TextDecoration.underline
                            ),),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        Obx(
                          () {
                            if (podcastController.podcasts.isEmpty) {
                              return Center(child: Text('لا يوجد بودكاستات متاحة'));
                            } else {
                              return SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: podcastController.podcasts.map((podcast) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 15),
                                      child: InkWell(
                                        onTap: () {
                                      Get.to(PodcastDetailsPage(podcast: podcast));
                                        },
                                        child: Column(
                                          children: [
                                            Container(
                                              height: 200,
                                              width: 140,
                                              decoration: BoxDecoration(
                                                border: Border.all(color: Colors.grey),
                                                borderRadius: BorderRadius.circular(8.0),
                                              ),
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(8.0),
                                                child: Image.network(
                                                  podcast.coverUrl,
                                                  height: 200,
                                                  width: 140,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error, stackTrace) {
                                                    return Icon(Icons.broken_image, size: 100);
                                                  },
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 10),
                                            Text(
                                              podcast.title,
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                            Text(
                                              podcast.description,
                                              style: TextStyle(
                                                fontSize: 13,color: Colors.grey
                                                
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  SizedBox(height: 40,),
                  // قسم الإذاعات
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(" الإذاعات", style: GoogleFonts.cairo(fontSize: 25)),
                          InkWell(
                            onTap: () {
                              Get.to(RadioGridPage());
                            },
                            child: Text("المزيد" ,
                                 style: GoogleFonts.cairo(
                                  color: Colors.blue,
                              fontSize: 17,
                              decoration: TextDecoration.underline
                            ),),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Obx(() {
  if (radioController.radios.isEmpty) {
    return Center(child: Text('لا توجد إذاعات متاحة'));
  } else {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: radioController.radios.map((radio) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: InkWell(
              onTap: () async {
                await podcastController.fetchPodcastsByRadio(radio['id']);
                Get.to(PodcastsByRadioPage(stationId: radio['id']));
              },
              child: Column(
                children: [
                  // الكارد دائري
                  Container(
                    height: 120,
                    width: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle, // الكارد دائري
                      border: Border.all(color: Colors.grey),
                    ),
                    child: ClipOval( // لجعل الصورة دائرية
                      child: Image.network(
                        radio['imageUrl'],
                        height: 120,
                        width: 120,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.broken_image, size: 100);
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    radio['name'],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}),
                 SizedBox(height: 30), 
                  ],
                ),
                ],
              ),
            ],
          )],
        ),
      ),
    );
  }
}
