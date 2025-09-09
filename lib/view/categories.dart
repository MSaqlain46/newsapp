import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:second/modal/category_news_model.dart';
import 'package:second/view_modal/view_modal_repository.dart';

import 'home.dart';
import 'newsdetails.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  NewsViewModal newsViewModal =NewsViewModal();
  final format = DateFormat('MMMM dd, yyyy');
  String categoryName='general';

  List<String> categoryList=[
    'General','Entertainment','Health','Sports', 'Business','Entertainment'
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height*1;
    final width = MediaQuery.sizeOf(context).width*1;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        excludeHeaderSemantics: false,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categoryList.length,
                itemBuilder: (context, index ){
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: InkWell(
                      onTap: (){
                        categoryName= categoryList[index];
                        setState(() {
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 5,),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: categoryName== categoryList[index]? Colors.lightBlueAccent:Colors.greenAccent
                        ),
                        child: Center(
                          child: Text(categoryList[index].toString(),style: GoogleFonts.poppins(
                              fontSize: 17,fontWeight: FontWeight.w700)
                          ),
                        ),
                      ),
                    ),
                  );
                }),
          ),
          SizedBox(height: 20,),
          Expanded(
            child: FutureBuilder<CategoryNewsModel>(
              future: newsViewModal.fetchCategoryNewsModel(categoryName),
              builder: (BuildContext context ,  snapshot){
                if(snapshot.connectionState==ConnectionState.waiting){
                  return Center(
                      child: SpinKitCircle(
                        size: 50,
                        color: Colors.blue,
                      )
                  );
                }else{
                  return ListView.builder(
                      itemCount: snapshot.data!.articles!.length,
                      itemBuilder: (context,index){
                        DateTime dateTime =DateTime.parse(snapshot.data!.articles![index].publishedAt.toString());
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0,left: 10),
                          child: InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(
                                  builder: (context)=> NewsDetailsScreen(
                                      image: snapshot.data!.articles![index].urlToImage.toString(),
                                      newsTitle: snapshot.data!.articles![index].title.toString(),
                                      newsDate: snapshot.data!.articles![index].publishedAt.toString(),
                                      newsAuthor: snapshot.data!.articles![index].author.toString(),
                                      description: snapshot.data!.articles![index].description.toString(),
                                      content: snapshot.data!.articles![index].content.toString(),
                                      newsSource: snapshot.data!.articles![index].source!.name.toString())));
                            },
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: CachedNetworkImage(
                                    height: height*.18,
                                    width: width*.35,
                                    imageUrl:snapshot.data!.articles![index].urlToImage.toString(),
                                    fit: BoxFit.cover,
                                    placeholder: (context ,url)=>Container(
                                      child: spin_kit_2,
                                    ),
                                    errorWidget: (context, url ,error)=> Icon(Icons.error_outline),
                                  ),
                                ),
                                Expanded(child: SizedBox(
                                  height: height*.18,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(children: [
                                      Text(snapshot.data!.articles![index].title.toString(),
                                        maxLines: 3,
                                        style: GoogleFonts.poppins(fontSize: 15,fontWeight: FontWeight.w700)
                                      ),
                                      Spacer(),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(snapshot.data!.articles![index].source!.name.toString(),
                                          style: GoogleFonts.poppins(fontSize: 15,fontWeight: FontWeight.w600)
                                          ),
                                          Text(format.format(dateTime),
                                              style: GoogleFonts.poppins(fontSize: 15,fontWeight: FontWeight.w700)
                                          ),
                                        ],
                                      )
                                    ],),
                                  ),
                                ))
                              ],
                            ),
                          ),
                        );
                      });
                }
              },

            ),
          ),
        ],
      ),
    );
  }
}
