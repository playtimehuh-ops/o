import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Color(0xFF0E0F11),
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Color(0xFF0E0F11),
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  runApp(const BlobbitApp());
}

class BlobbitApp extends StatelessWidget {
  const BlobbitApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Blobbit',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF0E0F11),
      colorScheme: const ColorScheme.dark(
        surface: Color(0xFF0E0F11),
        primary: Color(0xFF4ADE80),
      ),
    ),
    home: const BlobbitHome(),
  );
}

class BlobbitHome extends StatefulWidget {
  const BlobbitHome({super.key});

  @override
  State<BlobbitHome> createState() => _BlobbitHomeState();
}

class _BlobbitHomeState extends State<BlobbitHome> {
  late final WebViewController _web;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _web = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF0E0F11))
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (_) {
          if (mounted) setState(() => _loading = true);
        },
        onPageFinished: (_) {
          if (mounted) setState(() => _loading = false);
        },
        onWebResourceError: (error) {
          // The bundled app stays available offline; the page itself reports
          // failures for its online-only chat and payment network requests.
          if (error.isForMainFrame == true && mounted) {
            setState(() => _loading = false);
          }
        },
      ))
      ..loadFlutterAsset('assets/blobbit.html');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFF0E0F11),
    body: Stack(
      fit: StackFit.expand,
      children: [
        WebViewWidget(controller: _web),
        if (_loading)
          const Center(
            child: CircularProgressIndicator(color: Color(0xFF4ADE80)),
          ),
      ],
    ),
  );
}
