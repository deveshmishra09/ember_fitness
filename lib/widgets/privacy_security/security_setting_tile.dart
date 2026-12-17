import 'package:flutter/material.dart';

class SecuritySettingTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;

  final bool? value;
  final ValueChanged<bool>? onChanged;

  final VoidCallback? onTap;

  final bool enabled;

  const SecuritySettingTile({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
    this.value,
    this.onChanged,
    this.onTap,
    this.enabled = true,
  }) : assert(
          value == null || onChanged != null,
          'If value is provided, onChanged must also be provided.',
        );

  @override
  Widget build(BuildContext context) {
    final bool isSwitch = value != null && onChanged != null;
    final bool isNavigation = onTap != null;

    return Opacity(
      opacity: enabled ? 1.0 : 0.55,
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: enabled && isNavigation ? onTap : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 12,
          ),
          child: Row(
            children: [
              _buildIcon(),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    if (subtitle != null) ...[
                      const SizedBox(height: 3),

                      Text(
                        subtitle!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          height: 1.3,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(width: 8),

              if (isSwitch)
                Switch.adaptive(
                  value: value!,
                  onChanged: enabled ? onChanged : null,
                )
              else if (isNavigation)
                Icon(
                  Icons.chevron_right,
                  size: 21,
                  color: Colors.grey[400],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: iconColor,
        size: 20,
      ),
    );
  }
}