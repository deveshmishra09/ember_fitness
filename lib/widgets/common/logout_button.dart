import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

class LogoutButton extends StatefulWidget {
  const LogoutButton({super.key});

  @override
  State<LogoutButton> createState() => _LogoutButtonState();
}

class _LogoutButtonState extends State<LogoutButton> {
  bool isPressed = false;
  bool isLoading = false;

  Future<void> handleTap() async {
  if (isLoading) return;

  setState(() {
    isPressed = true;
    isLoading = true;
  });

  try {
    await AuthService.instance.signOut();

    if (!mounted) return;

    Navigator.of(context).popUntil(
      (route) => route.isFirst,
    );
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Unable to log out: $e'),
      ),
    );
  } finally {
    if (mounted) {
      setState(() {
        isPressed = false;
        isLoading = false;
      });
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isPressed
            ? const Color(0xFFFFF1F1)
            : Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: handleTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading)
              const SizedBox(
                width: 15,
                height: 15,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.red,
                ),
              )
            else
              const Icon(
                Icons.logout,
                size: 15,
                color: Colors.red,
              ),

            const SizedBox(width: 7),

            Text(
              isLoading ? 'Logging Out...' : 'Log Out',
              style: const TextStyle(
                color: Colors.red,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}