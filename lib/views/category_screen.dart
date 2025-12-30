import 'dart:convert';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:news_app/view_model/view_model.dart';

import '../models/category_model.dart';
import 'detail_page.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final format = DateFormat("MMMM dd, yyyy");

  String category = "General";

  List<String> categoryButton = [
    'General',
    'Entertainment',
    'Health',
    'Sports',
    'Business',
    'Technology',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.deepPurple),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height / 20,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categoryButton.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      category = categoryButton[index];
                      setState(() {});
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        // vertical: 8,
                        horizontal: 15,
                      ),
                      margin: EdgeInsets.symmetric(
                        // vertical: 10,
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: category == categoryButton[index]
                            ? Colors.deepPurple
                            : Colors.grey,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          categoryButton[index],
                          style: GoogleFonts.poppins(color: Colors.white),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: FutureBuilder(
                future: ViewModelClass.fetchCatNews(category),
                builder: (BuildContext context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: SpinKitCircle(size: 90, color: Colors.deepPurple),
                    );
                  } else {
                    return ListView.builder(
                      itemCount: snapshot.data?.articles?.length,
                      itemBuilder: (context, index) {
                        DateTime dateTime = DateTime.parse(
                          snapshot.data!.articles![index].publishedAt
                              .toString(),
                        );

                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          child: InkWell(
                            onTap: (){
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailPage(
                                    img: snapshot.data!.articles![index].urlToImage
                                        .toString(),
                                    title: snapshot.data!.articles![index].title
                                        .toString(),
                                    date: snapshot
                                        .data!
                                        .articles![index]
                                        .publishedAt
                                        .toString(),
                                    news: snapshot
                                        .data!
                                        .articles![index]
                                        .source!
                                        .name
                                        .toString(),
                                    content: snapshot.data!.articles![index].content
                                        .toString(),
                                    description: snapshot
                                        .data!
                                        .articles![index]
                                        .description
                                        .toString(),
                                  ),
                                ),
                              );
                            },
                            child: Card(
                                elevation: 5,
                                child: Padding(padding: EdgeInsets.all(20),child: Column(
                                  children: [
                                    Container(
                                      padding:EdgeInsets.symmetric(vertical: 15),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(15),
                                        child: Image.network(
                                          snapshot.data!.articles![index].urlToImage
                                              .toString(),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Text(snapshot.data!.articles![index].title.toString(),style: GoogleFonts.poppins(fontSize: 15,color: Colors.deepPurple),maxLines: 3,),
                                    SizedBox(height: 20,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(snapshot.data!.articles![index].source!.name.toString(),style: GoogleFonts.poppins(fontSize: 13,color: Colors.deepPurple)),
                                        Text(format.format(dateTime).toString(),style: GoogleFonts.poppins(fontSize: 13,color: Colors.deepPurple),overflow: TextOverflow.clip,),
                                      ],
                                    )
                                  ],
                                ),)
                            ),
                          )
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
