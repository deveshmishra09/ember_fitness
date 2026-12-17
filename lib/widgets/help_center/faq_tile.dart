import 'package:flutter/material.dart';

class FaqTile extends StatelessWidget {
  final String question;
  final String answer;
  final bool initiallyExpanded;

  static const Color helpGreen = Color(0xFF21C46B);

  const FaqTile({
    super.key,
    required this.question,
    required this.answer,
    this.initiallyExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      color: Colors.grey[200],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,

        tilePadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 2,
        ),

        childrenPadding: const EdgeInsets.fromLTRB(
          20,
          0,
          20,
          18,
        ),

        shape: const Border(),

        collapsedShape: const Border(),

        iconColor: helpGreen,

        collapsedIconColor: Colors.grey,

        title: Text(
          question,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),

        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              answer,
              style: TextStyle(
                fontSize: 12,
                height: 1.4,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }
}