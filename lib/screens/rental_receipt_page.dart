import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart' as urlLauncher;
import 'webview_screen.dart';
import 'pdf_preview_page.dart';

class RentalReceiptPage extends StatelessWidget {
  const RentalReceiptPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('レンタカー料金明細書'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'トヨタレンタカー料金精算明細書をPDFで表示します',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PdfPreviewPage(),
                  ),
                );
              },
              child: const Text('PDF表示'),
            ),
            const SizedBox(height: 20),
            // ウェブビュー画面へのナビゲーションボタンを追加
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WebViewScreen(
                      url: 'https://toyota.jp/',
                      title: 'Webviewサンプル(開く)',
                      printPdf: 2,
                    ),
                  ),
                );
              },
              child: const Text('ウェブサイト表示(開く)'),
            ),
            const SizedBox(height: 20),
            // ウェブビュー画面へのナビゲーションボタンを追加
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WebViewScreen(
                      url: 'https://toyota.jp/',
                      title: 'Webviewサンプル(印刷)',
                      printPdf: 1,
                    ),
                  ),
                );
              },
              child: const Text('ウェブサイト表示(印刷)'),
            ),
            const SizedBox(height: 20),
            // ウェブビュー画面へのナビゲーションボタンを追加
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WebViewScreen(
                      url: 'https://toyota.jp/',
                      title: 'Webviewサンプル(そのまま)',
                      printPdf: 0,
                    ),
                  ),
                );
              },
              child: const Text('ウェブサイト表示(そのまま)'),
            ),
            const SizedBox(height: 20),
            // ウェブビュー画面へのナビゲーションボタンを追加
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WebViewScreen(
                      url: 'https://toyota.jp/',
                      title: 'Webviewサンプル(選んで保存)',
                      printPdf: 3,
                    ),
                  ),
                );
              },
              child: const Text('ウェブサイト表示(選んで保存)'),
            ),
            const SizedBox(height: 20),
            // ウェブビュー画面へのナビゲーションボタンを追加
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WebViewScreen(
                      url: 'https://mozilla.github.io/pdf.js/web/viewer.html',
                      title: 'Webviewサンプル(そのまま pdf.js)',
                      printPdf: 0,
                    ),
                  ),
                );
              },
              child: const Text('ウェブサイト表示(そのまま pdf.js)'),
            ),
            const SizedBox(height: 20),
            // ウェブビュー画面へのナビゲーションボタンを追加
            ElevatedButton(
              onPressed: () {
                urlLauncher.launchUrl(
                  Uri.parse('https://toyota.jp/')
                );
              },
              child: const Text('in app browser'),
            ),
          ],
        ),
      ),
    );
  }
}