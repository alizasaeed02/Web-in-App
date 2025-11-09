import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
class webpage extends StatefulWidget {
  const webpage({super.key});

  @override
  State<webpage> createState() => _webpageState();
}

class _webpageState extends State<webpage> {
  final controllr =WebViewController()
  ..setJavaScriptMode(JavaScriptMode.unrestricted)
  ..setBackgroundColor(Colors.transparent)
    ..setNavigationDelegate(
      NavigationDelegate(
        onProgress: (int progress)
          {},
  onPageStarted:(String url){},
  onPageFinished:(String url){},
  onWebResourceError:(WebResourceError error){},
  onNavigationRequest:(NavigationRequest request){
   if (request.url.startsWith('https://www.youtube.com/'))
  {
    return NavigationDecision.prevent;
  }
          return NavigationDecision.navigate;
  }
        )
    )
  ..loadRequest(Uri.parse('https://flutter.dev'));
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text('WebView in flutter'),
      ),
      body:WebViewWidget(controller: controllr)
    );
  }
}
