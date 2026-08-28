import 'package:app_bocks/admin-novels/controller-novels/controller-novel.dart';
import 'package:app_bocks/admin-novels/model-novel/model-novel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_bocks/Models/BookModel.dart';
import 'package:app_bocks/Components/BackButton.dart';
import 'package:app_bocks/Components/MutiLineTextFormField.dart';
import 'package:app_bocks/Components/MyTextFormField.dart';
import 'package:app_bocks/Config/Colors.dart';

class EditNovelPage extends StatefulWidget {
  final NovelModel book;

  EditNovelPage({required this.book});

  @override
  State<EditNovelPage> createState() => _EditNovelPageState();
}

class _EditNovelPageState extends State<EditNovelPage> {
    late NovelController novelController;

    @override
  void initState() {
    super.initState();
    novelController = Get.put(NovelController()); 
    
    
    // Pre-fill the controllers with the current book data
    novelController.title.text = widget.book.title!;
    novelController.des.text = widget.book.description!;
    novelController.auth.text = widget.book.author!;
    novelController.aboutAuth.text = widget.book.aboutAuthor!;
    novelController.price.text = widget.book.price.toString();
    novelController.pages.text = widget.book.pages.toString();
    novelController.language.text = widget.book.language!;
    novelController.audioLen.text = widget.book.audioLen!;
    novelController.selectedCategory.value = widget.book.category!;
    novelController.imageUrl.value = widget.book.coverUrl!; // Assuming coverUrl holds the image URL
  }

  @override
  Widget build(BuildContext context) {
    
  
    List<String> categories = ["Travel", "Love Story", "Science Fiction", "Fantasy"];

    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Book'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              color: Colors.amber,
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 20),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyBackButton(),
                          Text(
                            "EDIT BOOK",
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(color: Colors.black),
                          ),
                          SizedBox(width: 70)
                        ],
                      ),
                      SizedBox(height: 60),
                      InkWell(
                          onTap: () {
                            novelController.pickImageNovels();
                          },
                          child: Obx(
                            () => Container(
                              height: 190,
                              width: 150,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.amberAccent),
                              child: Center(
                                child: novelController.isImageUploading.value
                                    ? CircularProgressIndicator(
                                        color: primaryColor,
                                      )
                                    : novelController.imageUrl.value == ""
                                        ? Image.asset("Assets/Icons/addImage.png")
                                        : ClipRRect(
                                            borderRadius: BorderRadius.circular(10),
                                            child: Image.network(
                                              novelController.imageUrl.value,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                              ),
                            ),
                          )),
                      SizedBox(height: 20),
                    ],
                  ),
                )
              ]),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(children: [
                Row(
                  children: [
                    Expanded(
                      child: Obx(
                        () => Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: novelController.pdfUrl.value == "" ? Colors.blue : Colors.red,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: novelController.isPdfUploading.value
                              ? Center(
                                  child: CircularProgressIndicator(
                                    color: backgroudColor,
                                  ),
                                )
                              : novelController.pdfUrl.value == ""
                                  ? InkWell(
                                      onTap: () {
                                        novelController.pickPDFNovels();
                                      },
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Image.asset("Assets/Icons/upload.png"),
                                          SizedBox(width: 8),
                                          Text(
                                            "Book PDF",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyLarge
                                                ?.copyWith(color: Colors.amber),
                                          ),
                                        ],
                                      ),
                                    )
                                  : InkWell(
                                      onTap: () {
                                        novelController.pdfUrl.value = "";
                                      },
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "Assets/Icons/delete.png",
                                            width: 20,
                                          ),
                                          SizedBox(width: 8),
                                          Text(
                                            "Delete Pdf",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyLarge
                                                ?.copyWith(color: Colors.amberAccent),
                                          ),
                                        ],
                                      ),
                                    ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                MyTextFormField(
                  hintText: "Book title",
                  icon: Icons.book,
                  controller: novelController.title,
                ),
                SizedBox(height: 10),
                MultiLineTextField(
                    hintText: "Book Description",
                    controller: novelController.des),
                SizedBox(height: 10),
                MyTextFormField(
                  hintText: "Author Name",
                  icon: Icons.person,
                  controller: novelController.auth,
                ),
                SizedBox(height: 10),
                MyTextFormField(
                  hintText: "About Author",
                  icon: Icons.person,
                  controller: novelController.aboutAuth,
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: MyTextFormField(
                        isNumber: true,
                        hintText: "Price",
                        icon: Icons.currency_rupee,
                        controller: novelController.price,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: MyTextFormField(
                        hintText: "Pages",
                        isNumber: true,
                        icon: Icons.book,
                        controller: novelController.pages,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: MyTextFormField(
                        hintText: "Language",
                        icon: Icons.language,
                        controller: novelController.language,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: MyTextFormField(
                        hintText: "Audio Len",
                        icon: Icons.audiotrack,
                        controller: novelController.audioLen,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "Select Category",
                    border: OutlineInputBorder(),
                  ),
                  items: categories
                      .map((category) => DropdownMenuItem(
                            value: category,
                            child: Text(category),
                          ))
                      .toList(),
                  value: novelController.selectedCategory.value,
                  onChanged: (value) {
                    novelController.selectedCategory.value = value!;
                  },
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              width: 2,
                              color: Colors.red,
                            )),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.close,
                              color: Colors.red,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "CANCEL",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                        child: Obx(
                      () => Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: novelController.isPdfUploading.value
                            ? Center(
                                child: CircularProgressIndicator(),
                              )
                            : InkWell(
                                onTap: () {
                                  novelController.updateNovels(widget.book.id!);
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.upload_sharp,
                                      color: Colors.amberAccent,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      "UPDATE",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(color: Colors.amber),
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    )),
                  ],
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
