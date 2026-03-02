import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:my_first_app/model/shown_category.dart';

class showncategory_news {
  List<ShownCategory> categories = [];

  Future getcategorynews(String category) async {
    String url =
        "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=f683eaf152e54dcea7f50ccaadda3dd9";

    var resoponce = await http.get(Uri.parse(url));
    var jesondata = jsonDecode(resoponce.body);

    if (jesondata['status'] == "ok") {
      jesondata["articles"].forEach((element) {
        if (element["urlToImage"] != null && element["description"] != null) {
          ShownCategory showncategory = ShownCategory(
            title: element["title"],
            desc: element["description"],
            urlToimg: element["urlToImage"],
            url: element["url"],
          );
          categories.add(showncategory);
        }
      });
    }
  }
}
