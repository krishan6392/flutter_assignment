import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../data/models/transaction_model.dart';

class CsvExporter {
  static Future<void> exportTransactions(
    List<TransactionModel> transactions,
  ) async {
    List<List<dynamic>> rows = [
      ['Date', 'Title', 'Amount', 'Category', 'Type', 'Description'],
    ];

    for (var transaction in transactions) {
      rows.add([
        transaction.date.toIso8601String(),
        transaction.title,
        transaction.amount,
        transaction.category,
        transaction.type.toString().split('.').last,
        transaction.description,
      ]);
    }

    String csv = const ListToCsvConverter().convert(rows);

    final directory = await getApplicationDocumentsDirectory();
    final path =
        '${directory.path}/transactions_${DateTime.now().millisecondsSinceEpoch}.csv';
    final file = File(path);
    await file.writeAsString(csv);

    await Share.shareXFiles([XFile(path)], text: 'My Transactions');
  }
}
