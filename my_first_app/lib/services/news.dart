import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:my_first_app/model/articlemodel.dart';

class News {
  List<Articlemodel> news = [];

  Future<void> getnews() async {
    String apiKey = "f683eaf152e54dcea7f50ccaadda3dd9";

    String url =
        "https://newsapi.org/v2/everything?q=tesla&sortBy=publishedAt&apiKey=$apiKey";

    try {
      var response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        var jsonData = jsonDecode(response.body);

        if (jsonData["status"] == "ok") {
          jsonData["articles"].forEach((element) {
            if (element["urlToImage"] != null &&
                element["description"] != null) {
              Articlemodel articleModel = Articlemodel(
                title: element["title"],
                desc: element["description"],
                urlToimage: element["urlToImage"],
                url: element["url"],
              );
              news.add(articleModel);
            }
          });
        }
      } else {
        print("API Error: ${response.statusCode} - ${response.body}");
      }
    } catch (e) {
      print("Network Error: $e");
    }
  }
}
