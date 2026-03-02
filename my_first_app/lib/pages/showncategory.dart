import "package:flutter/material.dart";
import "package:my_first_app/model/shown_category.dart";
import "package:my_first_app/pages/article.dart";
import "package:my_first_app/services/category.dart";

// ignore: must_be_immutable
class CategoryNews extends StatefulWidget {
  String name;
  CategoryNews({super.key, required this.name});

  @override
  State<CategoryNews> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<CategoryNews> {
  List<ShownCategory> categories = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    getNews();
  }

  void getNews() async {
    showncategory_news newsService = showncategory_news();
    await newsService.getcategorynews(widget.name.toLowerCase());
    setState(() {
      categories = newsService.categories;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 194, 211, 242),
      body: Container(
        margin: const EdgeInsets.only(top: 40),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    widget.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: loading
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.builder(
                        itemCount: categories.length,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        itemBuilder: (context, index) {
                          return ShowCategoryTile(
                            image: categories[index].urlToimg!,
                            desc: categories[index].desc!,
                            title: categories[index].title!,
                            url: categories[index].title!,
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Added this Tile widget to display each news item
class ShowCategoryTile extends StatelessWidget {
  final String image, desc, title, url;
  const ShowCategoryTile({
    super.key,
    required this.url,
    required this.image,
    required this.desc,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ArticleView(blogurl: url)),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                image,
                height: 200,
                width: MediaQuery.of(context).size.width,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              maxLines: 2,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(desc, maxLines: 3, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
