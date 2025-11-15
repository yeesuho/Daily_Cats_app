import 'package:daily_cats_app/screens/detail_screen.dart';
import 'package:daily_cats_app/screens/upload_screen.dart';
import 'package:flutter/material.dart';

import '../models/cat.dart';

final List<Cat> cats = [
  Cat(
    id: "0",
    name: "별님이",
    title: "안녕하세요",
    link: "assets/images/cat_00.png",
    likeCount: 1004,
    replyCount: 6,
    created: DateTime(2025, 11, 13, 22, 14, 53, 982),
  ),
  Cat(
    id: "1",
    name: "냐옹이",
    title: "오늘의 귀염둥이",
    link: "assets/images/cat_01.png",
    likeCount: 1930,
    replyCount: 6,
    created: DateTime(2022, 11, 13, 22, 14, 53, 982),
  ),
  Cat(
    id: "2",
    name: "미야옹",
    title: "고양이",
    link: "assets/images/cat_02.png",
    likeCount: 10000,
    replyCount: 6,
    created: DateTime(2021, 11, 13, 22, 14, 53, 982),
  ),
  Cat(
    id: "3",
    name: "나비",
    title: "하하하",
    link: "assets/images/cat_03.png",
    likeCount: 500,
    replyCount: 6,
    created: DateTime(2020, 11, 13, 22, 14, 53, 982),
  ),
  Cat(
    id: "4",
    name: "김치",
    title: "냠냠",
    link: "assets/images/cat_04.png",
    likeCount: 14,
    replyCount: 6,
    created: DateTime(2019, 11, 13, 22, 14, 53, 982),
  ),
  Cat(
    id: "5",
    name: "바보",
    title: "예에ㅔ에",
    link: "assets/images/cat_05.png",
    likeCount: 11,
    replyCount: 6,
    created: DateTime(2017, 11, 13, 22, 14, 53, 982),
  ),
  Cat(
    id: "6",
    name: "깜둥이",
    title: "오예",
    link: "assets/images/cat_06.png",
    likeCount: 1550,
    replyCount: 6,
    created: DateTime(2018, 11, 13, 22, 14, 53, 982),
  ),
];

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Cats"),
        centerTitle: true,
        actions: [
          //업로드 화면으로 이동
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => const UploadScreen(),
              );
            },
            icon: const Icon(Icons.camera_alt),
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.only(
          top: 10.0,
          left: 10.0,
          right: 10.0,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 10.0,
          crossAxisSpacing: 10.0,
          childAspectRatio: 1.0,
        ),
        itemCount: cats.length,
        itemBuilder: (_, int index) => GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  cat: cats[index],
                ),
              ),
            );
          },
          child: Image.asset(
            //상세 화면으로 이동
            cats[index].link,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
