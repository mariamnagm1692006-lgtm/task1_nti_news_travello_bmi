import 'package:flutter/material.dart';
import 'package:task1_nti_news_travello_bmi/news/widget/tab_button_widget.dart';


class NewsScreen extends StatelessWidget {
  NewsScreen({super.key});

  List<Map<String, String>> categories = [
    {"title": "مجلة السياسة", "image": "assets/images/image1.jpeg"},
    {"title": "مجلة التكنولوجيا", "image": "assets/images/image2.jpeg"},
    {"title": "مجلة الرياضة", "image": "assets/images/image3.jpeg"},
    {"title": "مجلة السياحة", "image": "assets/images/image1.jpeg"},
    {"title": "مجلة الصحة", "image": "assets/images/image2.jpeg"},
    {"title": "مجلة حواء", "image": "assets/images/image1.jpeg"},
    {"title": "مجلة السيارات", "image": "assets/images/image2.jpeg"},
    {"title": "مجلة الاقتصاد", "image": "assets/images/image3.jpeg"},
    {"title": "مجلة الطعام", "image": "assets/images/image1.jpeg"},
    {"title": "مجلة الطعام", "image": "assets/images/image2.jpeg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child:Column(
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TabButton(
                    title: "الاخبار",
                    titleColor: Color(0xffF3201E),
                    containerColor: Color(0xFFFFFFFF),
                  ),
                  SizedBox(width: 12),
                  TabButton(
                    title: "المجلات",
                    titleColor: Color(0xFFFFFFFF),
                    containerColor: Color(0xffF3201E),
                  ),
                ],

              ),
              SizedBox(height: 18),

              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 0.01,
                      mainAxisSpacing: 1,
                      childAspectRatio: 1.3
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return Card(
                      title: categories[index]["title"]!,
                      imagepath: categories[index]["image"]!,
                    );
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






class Card extends StatelessWidget {
  Card({super.key, required this.title, required this.imagepath});
  String title;
  String imagepath;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(imagepath,fit: BoxFit.cover,),
        Positioned(
          right:16 ,
          left: 16,
          top: 98
          ,

          child: Container(
            decoration: BoxDecoration(
              color: Color(0xffF51111),
            ),
            child: Text(
              textAlign: .center,

              title,
              style: TextStyle(
                fontWeight: .w500,
                fontSize: 16,
                color: Color(0xffffffff),
              ),
            ),
          ),
        ),

      ],
    );
  }
}


