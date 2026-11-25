import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BackupRestorePage extends StatelessWidget {
  const BackupRestorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Backup & Restore'), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.download_outlined),
              title: const Text('Export Data'),
              subtitle: const Text('Create a backup of your inventory'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // TODO: Export Hive data and product images
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.upload_outlined),
              title: const Text('Import Data'),
              subtitle: const Text('Restore a previous inventory backup'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // TODO: Import and restore backup
              },
            ),
          ],
        ),
      ),
    );
  }
}
