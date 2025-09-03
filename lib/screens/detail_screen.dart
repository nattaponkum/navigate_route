import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  static const routeName = '/detail';
  
  // const DetailScreen({super.key, required this.message});
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, String>?;
    final String itemId = args?['id'] ?? 'No ID';
    final String itemTitle = args?['title'] ?? 'No Title';

    return Scaffold(
      appBar: AppBar(
        title: Text('Item ID: $itemId'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Text(message),
            Text('Item title: $itemTitle'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context,'สำเร็จ! ข้อมูลจากรายละเอียด');
              },
              child: Text('ย้อนกลับ'),
            ),
          ],
        ),
      ),
    );
  }
}