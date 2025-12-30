import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:news_app/models/news_model.dart';
import '../view_model/view_model.dart';
import 'category_screen.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

enum FilterList { bbcNews, aryNews, independent, cnn, alJazeera }

class _HomePageState extends State<HomePage> {
  final format = DateFormat("MMMM dd, yyyy");
  FilterList? selectedItem;
  String name = "bbc-news";


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsIconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        leading: IconButton(onPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CategoryScreen()),
          );
        }, icon:ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Image.asset("images/dots.webp"),
        )),

        actions: [
          PopupMenuButton<FilterList>(
            color: Colors.white,
            initialValue: selectedItem,
            onSelected: (FilterList item) {
              if (FilterList.bbcNews.name == item.name) {
                name = "bbc-news";
              }
              if (FilterList.aryNews.name == item.name) {
                name = "ary-news";
              }
              if (FilterList.alJazeera.name == item.name) {
                name = "abc-news";
              }
              if (FilterList.cnn.name == item.name) {
                name = "cnn";
              }

              setState(() {
                selectedItem = item;
              });
            },
            itemBuilder: (context) => <PopupMenuEntry<FilterList>>[
              PopupMenuItem<FilterList>(
                value: FilterList.bbcNews,
                child: Text(
                  "BBC News",
                  style: GoogleFonts.poppins(color: Colors.deepPurple),
                ),
              ),
              PopupMenuItem<FilterList>(
                value: FilterList.aryNews,
                child: Text(
                  "Ary News",
                  style: GoogleFonts.poppins(color: Colors.deepPurple),
                ),
              ),
              PopupMenuItem<FilterList>(
                value: FilterList.alJazeera,
                child: Text(
                  "ABC NEWS",
                  style: GoogleFonts.poppins(color: Colors.deepPurple),
                ),
              ),
              PopupMenuItem<FilterList>(
                value: FilterList.cnn,
                child: Text(
                  "CNN News",
                  style: GoogleFonts.poppins(color: Colors.deepPurple),
                ),
              ),
            ],
          ),
        ],
        title: Text(
          "New",
          style: GoogleFonts.poppins(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: MediaQuery.of(context).size.height / 2,
                width: MediaQuery.of(context).size.width,
                child: FutureBuilder<NewsModal>(
                  future: ViewModelClass.fetchNews(actName: name),
                  builder: (BuildContext context, snapshot) {
                    if(snapshot.connectionState == ConnectionState.waiting){
                      return SpinKitCircle(
                        color: Colors.deepPurple,
                        size: 80,
                      );
                    }else{
                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: snapshot.data?.articles?.length,
                        itemBuilder: (context, index) {
                          DateTime dateTime = DateTime.parse(
                            snapshot.data!.articles![index].publishedAt
                                .toString(),
                          );
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 15,
                            ),
                            child: Material(
                              elevation: 5,
                              borderRadius: BorderRadius.circular(20),
                              child: Stack(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => DetailPage(
                                            img: snapshot
                                                .data!
                                                .articles![index]
                                                .urlToImage
                                                .toString(),
                                            title: snapshot
                                                .data!
                                                .articles![index]
                                                .title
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
                                            content: snapshot
                                                .data!
                                                .articles![index]
                                                .content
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
                                    child: Container(
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(20),
                                        child: Image.network(
                                          snapshot
                                              .data!
                                              .articles![index]
                                              .urlToImage
                                              .toString(),
                                          width: MediaQuery.of(
                                            context,
                                          ).size.width,
                                          height: MediaQuery.of(
                                            context,
                                          ).size.height,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 20,
                                    left: 20,
                                    child: Card(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Container(
                                        width:
                                        MediaQuery.of(context).size.width /
                                            1.2,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(20),
                                          color: Colors.white,
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 10,
                                            horizontal: 10,
                                          ),
                                          child: Column(
                                            children: [
                                              Text(
                                                snapshot
                                                    .data!
                                                    .articles![index]
                                                    .title
                                                    .toString(),
                                                style: GoogleFonts.poppins(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.deepPurple,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.clip,
                                              ),
                                              SizedBox(height: 20),
                                              Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment
                                                    .spaceBetween,
                                                children: [
                                                  Text(
                                                    snapshot
                                                        .data!
                                                        .articles![index]
                                                        .source!
                                                        .name
                                                        .toString(),
                                                    style: GoogleFonts.poppins(
                                                      fontWeight: FontWeight.bold,
                                                      color: Colors.deepPurple,
                                                    ),
                                                    maxLines: 2,
                                                    overflow: TextOverflow.clip,
                                                  ),
                                                  Text(
                                                    format.format(dateTime),
                                                    style: GoogleFonts.poppins(
                                                      fontWeight: FontWeight.bold,
                                                      color: Colors.deepPurple,
                                                    ),
                                                    maxLines: 2,
                                                    overflow: TextOverflow.clip,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    }
                  },
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: EdgeInsets.only(left: 10, right: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "General News",
                      style: GoogleFonts.poppins(
                        color: Colors.deepPurple,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                height: MediaQuery.of(context).size.height,
                child: FutureBuilder(
                  future: ViewModelClass.fetchCatNews("General"),
                  builder: (BuildContext context, snapshot) {
                    if(snapshot.connectionState == ConnectionState.waiting){
                      return Text("Welcome",style: GoogleFonts.poppins(fontSize: 20,color: Colors.deepPurple,fontWeight: FontWeight.bold),);
                    }else{
                      return ListView.builder(
                        itemCount: snapshot.data?.articles?.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(left: 10, bottom: 15),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DetailPage(
                                          img: snapshot
                                              .data!
                                              .articles![index]
                                              .urlToImage
                                              .toString(),
                                          title: snapshot
                                              .data!
                                              .articles![index]
                                              .title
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
                                          content: snapshot
                                              .data!
                                              .articles![index]
                                              .content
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
                                  child: Container(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Image.network(
                                        snapshot.data!.articles![index].urlToImage
                                            .toString(),
                                        width:
                                        MediaQuery.of(context).size.width /
                                            2.5,
                                        height:
                                        MediaQuery.of(context).size.height /
                                            4,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Container(
                                    width:
                                    MediaQuery.of(context).size.width / 2.4,
                                    child: Wrap(
                                      children: [
                                        Text(
                                          snapshot.data!.articles![index].title
                                              .toString(),
                                          style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            color: Colors.deepPurple.shade900,
                                          ),
                                          maxLines: 2,
                                        ),
                                        SizedBox(height: 5),
                                        Text(
                                          snapshot
                                              .data!
                                              .articles![index]
                                              .description
                                              .toString(),
                                          style: GoogleFonts.poppins(
                                            fontSize: 13,
                                            color: Colors.grey,
                                          ),
                                          maxLines: 3,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
      ),
    );
  }
}
