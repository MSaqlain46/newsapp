import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class NewsDetailsScreen extends StatefulWidget {
 final String image, newsTitle, newsDate,newsAuthor,description,content,  newsSource;
  const NewsDetailsScreen({super.key, required this.image, required this.newsTitle,
    required this.newsDate, required this.newsAuthor, required this.description,
    required this.content, required this.newsSource});

  @override
  State<NewsDetailsScreen> createState() => _NewsDetailsScreenState();
}
class _NewsDetailsScreenState extends State<NewsDetailsScreen> {
  final format = DateFormat('MMMM dd, yyyy');
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 1;
    DateTime dateTime=DateTime.parse(widget.newsDate);
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        children: [
          SizedBox(
            height: height*.45,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(40),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CachedNetworkImage(
                  imageUrl: widget.image,
                fit: BoxFit.cover,
                placeholder: (context, url) => Center(child: CircularProgressIndicator()),
                ),
              ),
            ),
          ),
          SizedBox(height: 10,),
          Container(
            margin: EdgeInsets.only(
              top: height*.4,),
            padding: EdgeInsets.all(20),
            height: height*.6,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(40),
            ),),
            child: ListView(
              children: [
                Text(widget.newsTitle,style: GoogleFonts.poppins(
                    fontSize: 20,fontWeight: FontWeight.w600),),
                SizedBox(height: height*.02,),
                Row(
                  children: [
                    Expanded(
                      child: Text(widget.newsSource,style:GoogleFonts.poppins(
                          fontSize: 11,fontWeight: FontWeight.w600),),
                    ),
                    Text(format.format(dateTime),style:GoogleFonts.poppins(
                        fontSize: 10,fontWeight: FontWeight.w600),),
                  ],
                ),
                SizedBox(height: height*.03,),
                Text(widget.description,style:GoogleFonts.poppins(
                fontSize: 15,fontWeight: FontWeight.w500),),
              ],
            ),
          )
        ],
      ),
    );
  }
}
