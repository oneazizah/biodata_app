import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:biodata_app/main.dart'; // pastikan path sesuai project

void main() {
  testWidgets('Add new biodata and display in list', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const MyApp());

    // Pastikan AppBar muncul
    expect(find.text('Biodata App'), findsOneWidget);

    // Pastikan semua TextField muncul
    expect(find.widgetWithText(TextField, 'Nama'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'NIM'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Prodi'), findsOneWidget);

    // Masukkan data pertama
    await tester.enterText(find.widgetWithText(TextField, 'Nama'), 'Azizah');
    await tester.enterText(find.widgetWithText(TextField, 'NIM'), '123456');
    await tester.enterText(find.widgetWithText(TextField, 'Prodi'), 'TI');

    // Tekan tombol Tambah Data
    await tester.tap(find.text('Tambah Data'));
    await tester.pump(); // refresh UI

    // Pastikan data muncul di list
    expect(find.textContaining('Azizah'), findsOneWidget);
    expect(find.textContaining('123456'), findsOneWidget);
    expect(find.textContaining('TI'), findsOneWidget);

    // Masukkan data kedua
    await tester.enterText(find.widgetWithText(TextField, 'Nama'), 'Rina');
    await tester.enterText(find.widgetWithText(TextField, 'NIM'), '654321');
    await tester.enterText(find.widgetWithText(TextField, 'Prodi'), 'SI');

    await tester.tap(find.text('Tambah Data'));
    await tester.pump();

    // Pastikan data kedua muncul
    expect(find.textContaining('Rina'), findsOneWidget);
    expect(find.textContaining('654321'), findsOneWidget);
    expect(find.textContaining('SI'), findsOneWidget);
  });
}
