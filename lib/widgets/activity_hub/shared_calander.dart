import 'package:flutter/material.dart';

class SharedCalendar extends StatefulWidget {
  const SharedCalendar({super.key});

  @override
  State<SharedCalendar> createState() => _SharedCalendarState();
}

class _SharedCalendarState extends State<SharedCalendar> {
  int selectedRow = 3;
  int selectedColumn = 6;

  // true = orange / available
  // false = grey / unavailable
  final List<List<bool>> availability = [
    [true, true, false, true, true, true, false],
    [true, true, true, false, true, true, true],
    [true, true, true, true, false, false, true],
    [true, true, true, true, true, true, true],
  ];

  final List<String> weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9FB),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Weekday header
          Row(
            children: weekdays.map((day) {
              return Expanded(
                child: Center(
                  child: Text(
                    day,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF77777D),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 10),

          // Calendar grid
          Column(
            children: List.generate(
              availability.length,
              (row) => Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: Row(
                  children: List.generate(availability[row].length, (column) {
                    final isSelected =
                        row == selectedRow && column == selectedColumn;

                    return Expanded(
                      child: Center(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedRow = row;
                              selectedColumn = column;
                            });
                          },
                          child: CalendarDot(
                            available: availability[row][column],
                            selected: isSelected,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),

            child: const Text(
              '"Sustainability is about the long game. Those\n'
              'grey squares? They are essential recovery\n'
              'blocks."',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Color(0xFF777777),
                height: 1.55,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CalendarDot extends StatelessWidget {
  final bool available;
  final bool selected;

  const CalendarDot({
    super.key,
    required this.available,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFFF7945);
    const grey = Color(0xFFF0F1F5);

    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: available ? orange : grey,
        border: selected ? Border.all(color: orange, width: 2) : null,
      ),
      child: selected
          ? Container(
              margin: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: orange,
              ),
            )
          : null,
    );
  }
}
