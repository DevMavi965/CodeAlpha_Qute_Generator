import 'dart:convert';


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:quote_generator/Quto_Model.dart';
import 'package:google_fonts/google_fonts.dart';
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  // curl -X GET "https://api.api-ninjas.com/v2/quotes?categories=success,wisdom" \
  // -H "X-Api-Key: AE/c+9aZDYLLVIbfOhxDbg==0MQXHl6at4DGWaUL"

  String apikey="AE/c+9aZDYLLVIbfOhxDbg==0MQXHl6at4DGWaUL";
  bool loading=false;
  Quto quto=Quto(title: "title",author: "author");
  String url="https://api.api-ninjas.com/v2/randomquotes?categories=success,wisdom";
   getQutes()async{
     setState(() {
       loading=true;
     });
    try{
    final response=await http.get(Uri.parse(url),
      headers: {
        'X-Api-Key': apikey,
         'Accept': 'application/json'
      },

    );
    final data=await jsonDecode(response.body);
    print(response.statusCode);
    // print(data[0]);
    quto.title=data[0]['quote'];
    quto.author=data[0]['author'];

    }catch(e){
      print("Error:$e");
    }finally{
      setState(() {
        loading=false;
      });
    }
}
@override
  void initState() {
    getQutes();
     // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      body: loading?Center(
        child: CircularProgressIndicator(
          color:  Color.fromARGB(250, 168, 37, 176),
          strokeWidth: 5,
        ),
      ):Column(
        children: [
          SafeArea(

              child: Container(
                height: 350,
               width: double.infinity,
               margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              // color: Color.fromARGB(250, 0, 166, 124),
              gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft
                  ,colors: [
                 Color.fromARGB(250, 0, 166, 124),
                Color.fromARGB(250, 168, 37, 176),
                Color.fromARGB(250, 37, 131, 44),



              ]),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: Offset(2, 2), // changes position of shadow
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: Offset(-2, -2), // changes position of shadow
                ),
              ],
              border: Border.all(

                color: Colors.black,
                width: 0.01
              )
            ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 3
                    )
                  ),
                  child: Icon(CupertinoIcons.book,size: 40,color: Colors.white,fontWeight: FontWeight.bold,)),
              Text(quto.title,textAlign: TextAlign.center,style: GoogleFonts.sirinStencil(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),),
              Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: Colors.white,
                          width: 3
                      )
                  ),
                  child: Icon(CupertinoIcons.person_fill,size: 40,color: Colors.white,fontWeight: FontWeight.bold,)),
              Text(quto.author,textAlign: TextAlign.center,style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),),

            ],
          ),
              ),

          ),
          SizedBox(height: 20,),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(

              backgroundColor:  Color.fromARGB(250, 168, 37, 176),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: getQutes, label: Text("Next Quote",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w700),),
            icon: Icon(CupertinoIcons.arrow_2_circlepath,size: 20,color: Colors.white,),)
        ],
      ),
    );
  }
}
