import 'package:flutter/material.dart';
import '../../../models/report_model.dart';
import '../../../shared/theme/app_theme.dart'; // corrected path

class ReportTile extends StatelessWidget {
  final ReportModel report;
  final VoidCallback onTap;

  const ReportTile({super.key, required this.report, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          radius: 28,
          backgroundImage: NetworkImage(report.imageUrl), // fixed
        ),
        title: Text(
          report.description,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          'Reported at: ${report.createdAt.toDate()}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
