import 'package:flutter/material.dart';

enum ActionType {
  week,
  month,
  year,
  all,
}

class DurationTab extends StatelessWidget {
  final ActionType selectedType;
  final ValueChanged<ActionType> onChanged;

  const DurationTab({
    super.key,
    required this.selectedType,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Container(
          height: 38,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTab(
                context,
                title: 'Week',
                type: ActionType.week,
              ),

              _buildTab(
                context,
                title: 'Month',
                type: ActionType.month,
              ),

              _buildTab(
                context,
                title: 'Year',
                type: ActionType.year,
              ),

              _buildTab(
                context,
                title: 'All',
                type: ActionType.all,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(
    BuildContext context, {
    required String title,
    required ActionType type,
  }) {
    final bool isSelected = selectedType == type;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          onChanged(type);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.all(3),
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.white
                : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Center(
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}