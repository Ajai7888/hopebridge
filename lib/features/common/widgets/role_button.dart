import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../constants/app_colors.dart';

class RoleButton extends StatelessWidget {
  final String role;
  final String route;

  const RoleButton({super.key, required this.role, required this.route});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: () => context.go(route),
      child: Text(
        "Continue as $role",
        style: const TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }
}
