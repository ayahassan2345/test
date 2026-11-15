import 'package:flutter/material.dart';
import 'package:test/features/azkar_details/widgets/zekr_card_widget.dart';

class AzkarDetailsSection extends StatelessWidget {
  final String zekrContent;
  final int count;
  const AzkarDetailsSection({
    super.key,
    required this.zekrContent,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return ZekrCardWidget(zekrContent: zekrContent, count: count);
  }
}
