// FILE: lib/citizen/widgets/report_summary_card.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../models/report_model.dart';
import '../../../constants/app_colors.dart';

class ReportSummaryCard extends StatelessWidget {
  final ReportModel report;
  final VoidCallback onTap;

  const ReportSummaryCard({Key? key, required this.report, required this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat(
      'dd MMM yyyy, hh:mm a',
    ).format(report.timestamp.toDate());

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: report.imageUrl.isNotEmpty
                    ? NetworkImage(report.imageUrl)
                    : null,
                child: report.imageUrl.isEmpty
                    ? const Icon(Icons.image_not_supported)
                    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      report.description,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      formattedDate,
                      style: TextStyle(fontSize: 14, color: AppColors.textGrey),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
