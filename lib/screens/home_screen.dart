import 'package:flutter/material.dart';
import 'package:navigate_route/screens/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  static const routeName = '/';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('หน้าหลัก')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            // final result = await Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) =>
            //         const DetailScreen(message: 'ข้อความจากหน้าหลัก!'),
            //   ),
            // );
            final result = await Navigator.pushNamed(
              context,
              DetailScreen.routeName,
              arguments: {
                'id': 'ARG-789',
                'title': 'ข้อมูลจาก Named Route Args',
              },
            );

            if (context.mounted) {
              String messageToShow;
              if (result != null && result is String) {
                messageToShow = 'ผลลัพธ์: $result';
              } else {
                messageToShow = 'ไม่มีผลลัพธ์กลับจากหน้ารายละเอียด';
              }
              ScaffoldMessenger.of(context)
                ..removeCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(messageToShow)));
            }
          },
          child: Text('ไปที่รายละเอียด'),
        ),
      ),
    );
  }
}
