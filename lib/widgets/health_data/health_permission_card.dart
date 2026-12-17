import 'package:flutter/material.dart';

class HealthPermissionCard extends StatelessWidget {
  final bool enabled;
  final VoidCallback? onPressed;

  static const Color emberOrange = Color(0xFFFF7A45);

  const HealthPermissionCard({
    super.key,
    this.enabled = true,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0EA),
        borderRadius: BorderRadius.circular(25),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool compact = constraints.maxWidth < 380;

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildIcon(),

                const SizedBox(height: 12),

                _buildContent(),

                if (onPressed != null) ...[
                  const SizedBox(height: 15),
                  _buildButton(),
                ],
              ],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildIcon(),

              const SizedBox(width: 15),

              Expanded(
                child: _buildContent(),
              ),

              if (onPressed != null) ...[
                const SizedBox(width: 12),
                _buildButton(),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      width: 48,
      height: 48,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.monitor_heart_outlined,
        color: emberOrange,
        size: 25,
      ),
    );
  }

  Widget _buildContent() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Health data access',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 4),

        Text(
          'Allow Ember Fitness to access your health '
          'data for more accurate activity tracking.',
          style: TextStyle(
            fontSize: 10,
            height: 1.4,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildButton() {
    return ElevatedButton(
      onPressed: enabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: emberOrange,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),
        minimumSize: const Size(0, 40),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: const Text(
        'Manage',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}