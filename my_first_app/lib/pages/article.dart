import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ArticleView extends StatefulWidget {
  final String blogurl;
  const ArticleView({super.key, required this.blogurl});

  @override
  State<ArticleView> createState() => _ArticleViewState();
}

class _ArticleViewState extends State<ArticleView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Buzz",
              style: TextStyle(
                color: Color(0xFF021228),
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
        centerTitle: true,
        elevation: 0.0,
      ),
      body: Container(
        child: WebView(
          initialUrl: widget.blogurl,
          javascriptMode: JavascriptMode.unrestricted,
        ),
      ),
    );
  }
}
