class ActivityData {
  final String day;
  final double value;
  final bool isSelected;

  ActivityData({
    required this.day,
    required this.value,
    this.isSelected = false,
  });
}