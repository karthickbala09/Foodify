import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vsflutter/core/constants/app_colors.dart';

class InfoSectionWidget extends StatelessWidget {
  final String title;
  final List<String> items;

  const InfoSectionWidget({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEAEAEA),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Title
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          /// Dynamic Items
          ...items.asMap().entries.map((entry) {
            int index = entry.key;
            String value = entry.value;

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Bullet or Number
                  Text(
                    title == "Instructions"
                        ? "${index + 1}. "
                        : "• ",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,color:
                        AppColors().primarycolor
                    ),
                  ),

                  /// Expanded Text (IMPORTANT)
                  Expanded(
                    child: Text(
                      value,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}