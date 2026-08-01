import 'package:flutter/material.dart';

/// A single stat card shown in the "Impact highlight" section
/// (e.g. "300+ Opportunities").
class ImpactStat {
  const ImpactStat({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;
}

/// Dummy stats matching the Home Page 2 wireframe. UI-only.
/// Note: the wireframe's "Livers impacted" is corrected to "Lives impacted".
const List<ImpactStat> dummyImpactStats = [
  ImpactStat(value: '300+', label: 'Opportunities', icon: Icons.rocket_launch_outlined),
  ImpactStat(value: '200+', label: 'Countries', icon: Icons.public_outlined),
  ImpactStat(value: '300+', label: 'Scholarships', icon: Icons.school_outlined),
  ImpactStat(value: '300+', label: 'Lives impacted', icon: Icons.favorite_border_rounded),
];
