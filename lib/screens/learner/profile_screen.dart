import 'package:flutter/material.dart';

import 'package:excelerate/services/auth_service.dart';
import 'package:excelerate/screens/role_selection.dart';

/// Learner Profile screen.
///
/// Matches the "Dashboard page 1" wireframe: avatar, a stack of
/// read-only field rows, and action buttons. Uses hardcoded
/// placeholder data for now — logout is fully wired to AuthService.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Placeholder user data — replace with real data later.
  static const String _name = '';
  static const String _email = '';
  static const String _phone = '';
  static const String _gender = '';
  static const String _country = '';
  static const String _location = '';
  static const String _languages = '';

  void _handleChangeDetailsTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Change Details — UI placeholder')),
    );
  }

  void _handleChangePasswordTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Change Password — UI placeholder')),
    );
  }

  Future<void> _handleLogoutTap(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: const Text('Log out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Log out', style: TextStyle(color: Colors.deepOrange)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    if (!context.mounted) return;

    await AuthService().signOut();

    if (!context.mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const RoleSelection()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            const Text(
              'Excelerate',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Profile',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),

            const SizedBox(height: 24),

            Center(
              child: _AvatarPlaceholder(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Change photo — UI placeholder')),
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            const _ProfileFieldRow(label: 'Name', value: _name),
            const SizedBox(height: 14),
            const _ProfileFieldRow(label: 'Email', value: _email),
            const SizedBox(height: 14),
            const _ProfileFieldRow(label: 'Phone', value: _phone),
            const SizedBox(height: 14),
            const _ProfileFieldRow(label: 'Gender', value: _gender),
            const SizedBox(height: 14),
            const _ProfileFieldRow(label: 'Country', value: _country),
            const SizedBox(height: 14),
            const _ProfileFieldRow(label: 'Location', value: _location),
            const SizedBox(height: 14),
            const _ProfileFieldRow(label: 'Languages', value: _languages),

            const SizedBox(height: 40),

            Center(
              child: Column(
                children: [
                  _ProfileActionButton(
                    label: 'Change Details',
                    onTap: () => _handleChangeDetailsTap(context),
                  ),
                  const SizedBox(height: 14),
                  _ProfileActionButton(
                    label: 'Change Password',
                    onTap: () => _handleChangePasswordTap(context),
                  ),
                  const SizedBox(height: 14),
                  _ProfileActionButton(
                    label: 'Log out',
                    onTap: () => _handleLogoutTap(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Large circular avatar placeholder, matching the "(Pic)" wireframe circle.
class _AvatarPlaceholder extends StatelessWidget {
  const _AvatarPlaceholder({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 110,
        height: 110,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey.shade300,
        ),
        alignment: Alignment.center,
        child: Icon(
          Icons.camera_alt_outlined,
          size: 30,
          color: Colors.grey.shade600,
        ),
      ),
    );
  }
}

/// Label + read-only rounded field box, matching each wireframe row.
class _ProfileFieldRow extends StatelessWidget {
  const _ProfileFieldRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final displayValue = value.trim().isEmpty ? 'Not set' : value;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 84,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            height: 42,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              displayValue,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                color: value.trim().isEmpty ? Colors.grey.shade600 : Colors.black87,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// "Change Details" / "Change Password" style button from the wireframe —
/// compact, centered, grey — rather than a full-width primary button.
class _ProfileActionButton extends StatelessWidget {
  const _ProfileActionButton({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 46,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey.shade300,
          elevation: 0,
          foregroundColor: Colors.black87,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
      ),
    );
  }
}