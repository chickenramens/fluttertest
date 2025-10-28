import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class PdfService {
  static Future<Uint8List> generateRentalReceiptPdf(PdfPageFormat format) async {
    final pdf = pw.Document();
    
    // 日本語フォントを読み込む
    final fontData = await rootBundle.load('assets/fonts/NotoSansJP-Regular.ttf');
    final ttf = pw.Font.ttf(fontData.buffer.asByteData());
    
    // 太字フォントを読み込む
    final boldFontData = await rootBundle.load('assets/fonts/NotoSansJP-Bold.ttf');
    final boldTtf = pw.Font.ttf(boldFontData.buffer.asByteData());

    // A4サイズのページを作成（横向きに変更） 
    final pageFormat = PdfPageFormat.a4.copyWith(
      marginTop: 10.0,
      marginBottom: 10.0,
      marginLeft: 10.0,
      marginRight: 10.0,
    );
    
    // テーマを設定
    final theme = pw.ThemeData.withFont(
      base: ttf,
      bold: boldTtf,
    );

    pdf.addPage(
      pw.MultiPage(
        pageFormat: pageFormat,
        theme: theme,
        maxPages: 2,
        build: (pw.Context context) {
          return [
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                // ヘッダー部分
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Expanded(
                      flex: 3,
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text('貸渡料金精算明細書（兼 ご請求書）',
                              style: pw.TextStyle(
                                  fontSize: 16, fontWeight: pw.FontWeight.bold)),
                          pw.SizedBox(height: 5),
                          pw.Text('Rental Agreement'),
                        ],
                      ),
                    ),
                    pw.Expanded(
                      flex: 1,
                      child: pw.Container(
                        alignment: pw.Alignment.topRight,
                        child: pw.Text('お客様控',
                            style: pw.TextStyle(fontSize: 12)),
                      ),
                    ),
                  ],
                ),

                pw.SizedBox(height: 10),

                // 貸渡人情報
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Expanded(
                      flex: 3,
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text('貸渡人',
                              style: pw.TextStyle(fontSize: 10)),
                          pw.Text('株式会社トヨタレンタリース札幌',
                              style: pw.TextStyle(
                                  fontSize: 12, fontWeight: pw.FontWeight.bold)),
                          pw.Text('新千歳空港ポプラ店',
                              style: pw.TextStyle(fontSize: 10)),
                          pw.Text('千歳市美々758-137',
                              style: pw.TextStyle(fontSize: 10)),
                          pw.Text('電話番号 0123-23-0100',
                              style: pw.TextStyle(fontSize: 10)),
                        ],
                      ),
                    ),
                    pw.Expanded(
                      flex: 2,
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text('発行年月日: 令和 2年 8月 1日',
                              style: pw.TextStyle(fontSize: 10)),
                          pw.Text('貸渡No.: 1238543',
                              style: pw.TextStyle(fontSize: 10)),
                          pw.Container(
                            padding: const pw.EdgeInsets.only(top: 5),
                            child: pw.Text('RA610R',
                                style: pw.TextStyle(fontSize: 8)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                pw.SizedBox(height: 10),

                // 借受人情報
                pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text('借受人',
                            style: pw.TextStyle(fontSize: 10)),
                        pw.Row(
                          children: [
                            pw.Text('氏名 ',
                                style: pw.TextStyle(fontSize: 10)),
                            pw.Text('鈴木 弘之 様',
                                style: pw.TextStyle(
                                    fontSize: 12, fontWeight: pw.FontWeight.bold)),
                          ],
                        ),
                        pw.Row(
                          children: [
                            pw.Text('住所 ',
                                style: pw.TextStyle(fontSize: 10)),
                            pw.Container(
                              width: 200,
                              height: 15,
                              color: PdfColors.grey300,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),

                pw.SizedBox(height: 10),

                // 車両情報
                pw.Container(
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(),
                  ),
                  padding: const pw.EdgeInsets.all(5),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('<お貸しする車両>',
                          style: pw.TextStyle(fontSize: 10)),
                      pw.Row(
                        children: [
                          pw.Expanded(
                            flex: 2,
                            child: pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text('貸渡車両 ハイエースZG',
                                    style: pw.TextStyle(fontSize: 10)),
                                pw.Text('登録No 札幌 303わ0885',
                                    style: pw.TextStyle(fontSize: 10)),
                                pw.Text('料金クラス V3-K    車両クラス W4-K',
                                    style: pw.TextStyle(fontSize: 10)),
                              ],
                            ),
                          ),
                          pw.Expanded(
                            flex: 1,
                            child: pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text('燃料 ガソリン',
                                    style: pw.TextStyle(fontSize: 10)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                pw.SizedBox(height: 10),

                // Placeholder for the rest of the PDF content
                pw.Center(
                  child: pw.Text('PDF Content - Rental Receipt Details',
                      style: pw.TextStyle(fontSize: 16)),
                ),
              ],
            )
          ];
        },
      ),
    );

    return pdf.save();
  }
}