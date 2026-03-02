import 'package:flutter/material.dart';
import 'package:my_first_app/model/articlemodel.dart';
import 'package:my_first_app/model/categorymodel.dart';
import 'package:my_first_app/pages/article.dart';
import 'package:my_first_app/pages/showncategory.dart';
import 'package:my_first_app/services/data.dart';
import 'package:my_first_app/services/news.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<CategoryModel> categories = [];
  List<Articlemodel> articles = [];
  bool _loading = true;

  @override
  void initState() {
    categories = getCategory();
    getnews();
    super.initState();
  }

  getnews() async {
    News newsClass = News();
    await newsClass.getnews();
    articles = newsClass.news;
    if (mounted) {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2EEEE),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.symmetric(
                  vertical: 40.0,
                  horizontal: 20.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- HEADER ---
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Buzz",
                          style: TextStyle(
                            color: Color.fromARGB(255, 110, 166, 245),
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                          ),
                        ),
                        Text(
                          "Line",
                          style: TextStyle(
                            color: Color(0xFF021228),
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30.0),

                    const Text(
                      "Hottest News",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                    const SizedBox(height: 15.0),
                    SizedBox(
                      height: 420,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: articles.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ArticleView(
                                    blogurl: articles[index].url!,
                                  ),
                                ),
                              );
                            },
                            child: NewsCard(
                              imageUrl: articles[index].urlToimage ?? "",
                              title: articles[index].title ?? "",
                              desc: articles[index].desc ?? "",
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 40),

                    const Text(
                      "Explore More",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 150,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          return CategoryTile(
                            categoryImage: categories[index].CategoryImage,
                            categoryName: categories[index].CategoryName,
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 40),

                    const Text(
                      "Trending News",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                    const SizedBox(height: 20),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: articles.length > 10 ? 10 : articles.length,
                      itemBuilder: (context, index) {
                        return TrendingTile(
                          imageUrl: articles[index].urlToimage ?? "",
                          title: articles[index].title ?? "",
                          desc: articles[index].desc ?? "",
                          blogUrl: articles[index].url!,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class TrendingTile extends StatelessWidget {
  final String imageUrl, title, desc, blogUrl;
  const TrendingTile({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.desc,
    required this.blogUrl,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ArticleView(blogurl: blogUrl),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        child: Material(
          elevation: 2.0,
          borderRadius: BorderRadius.circular(15),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: imageUrl != ""
                      ? Image.network(
                          imageUrl,
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                        )
                      : Container(height: 100, width: 100, color: Colors.grey),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        desc,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CategoryTile extends StatelessWidget {
  final String? categoryName, categoryImage;
  const CategoryTile({super.key, this.categoryName, this.categoryImage});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryNews(name: categoryName!),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(right: 20),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(55),
              child: Image.asset(
                categoryImage!,
                height: 110,
                width: 110,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              categoryName!,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}

class NewsCard extends StatelessWidget {
  final String imageUrl, title, desc;
  const NewsCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      child: Material(
        elevation: 3.0,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: imageUrl != ""
                    ? Image.network(
                        imageUrl,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      )
                    : Container(height: 180, color: Colors.grey),
              ),
              const SizedBox(height: 15),
              Text(
                title,
                maxLines: 2,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                desc,
                maxLines: 3,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const Spacer(),
              const Align(
                alignment: Alignment.bottomRight,
                child: Icon(Icons.arrow_forward, color: Color(0xff3280ef)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
