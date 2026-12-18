import 'package:flutter/material.dart';
import 'package:zevro/core/theme/app_theme.dart';

/// Gaming News feed shell (ready for Firestore `news` collection).
class NewsTabScreen extends StatelessWidget {
  const NewsTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ZevroColors.lightBg,
      appBar: AppBar(title: const Text('Gaming News')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: const Text(
              'Published news articles from the Admin News CMS will appear here.',
              style: TextStyle(color: ZevroColors.textSecondary),
            ),
          ),
        ),
      ),
    );
  }
}
