import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/rental_receipt_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'レンタカー料金明細書',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const RentalReceiptPage(),
    );
  }
}