import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rede_kids/notification_service.dart';
import 'package:rede_kids/time_ago.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Consumer<NotificationService>(
          builder: (BuildContext context, notificationService, Widget? child) {
            return Card(
              child: ListTile(
                title: Text(notificationService.msg ?? ''),
                trailing: Text(
                  timeAgo(notificationService.time ?? DateTime.now()),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
