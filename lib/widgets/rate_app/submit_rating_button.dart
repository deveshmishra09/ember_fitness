import 'package:flutter/material.dart';

class SubmitRatingButton extends StatelessWidget {
  final bool enabled;
  final bool loading;
  final VoidCallback? onPressed;
  final String text;

  static const Color emberOrange = Color(0xFFFF7A45);

  const SubmitRatingButton({
    super.key,
    required this.enabled,
    required this.onPressed,
    this.loading = false,
    this.text = 'Submit Rating',
  });

  @override
  Widget build(BuildContext context) {
    final bool interactive = enabled && !loading;

    return SizedBox(
      width: double.infinity,
      height: 52,
      child: Semantics(
        button: true,
        enabled: interactive,
        label: loading ? 'Submitting rating' : text,
        child: ElevatedButton(
          onPressed: interactive ? onPressed : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: emberOrange,
            foregroundColor: Colors.white,
            disabledBackgroundColor: Colors.grey[300],
            disabledForegroundColor: Colors.grey[500],
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
          ),
          child: loading
              ? const SizedBox(
                  width: 21,
                  height: 21,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  ),
                )
              : Text(
                  text,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }
}