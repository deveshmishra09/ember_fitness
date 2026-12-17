import 'package:flutter/material.dart';

class ContactSupportCard extends StatelessWidget {
  final VoidCallback? onTap;

  static const Color emberOrange = Color(0xFFFF7A45);

  const ContactSupportCard({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(25),
        onTap: onTap,
        child: Ink(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF0EA),
            borderRadius: BorderRadius.circular(25),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool compact = constraints.maxWidth < 360;

              if (compact) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildIcon(),

                    const SizedBox(height: 12),

                    _buildText(),

                    if (onTap != null) ...[
                      const SizedBox(height: 10),
                      const Align(
                        alignment: Alignment.centerRight,
                        child: Icon(
                          Icons.chevron_right,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ],
                );
              }

              return Row(
                children: [
                  _buildIcon(),

                  const SizedBox(width: 15),

                  Expanded(
                    child: _buildText(),
                  ),

                  if (onTap != null)
                    const Icon(
                      Icons.chevron_right,
                      color: Colors.grey,
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      width: 45,
      height: 45,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.mail_outline,
        color: emberOrange,
        size: 22,
      ),
    );
  }

  Widget _buildText() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Still need help?',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 3),

        Text(
          'Contact our support team',
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}