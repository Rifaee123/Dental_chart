import 'package:diagnosis_and_treatment/features/patients/presentation/pages/screens/patient_profile_view.dart';
import 'package:flutter/material.dart';

class CheckInScreen extends StatelessWidget {
  const CheckInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              _buildSectionCard(
                isDark,
                title: "Queue Status",
                action: const StatusTag(
                  label: "In Progress",
                  bg: Color(0xFFEFF6FF),
                  text: Color(0xFF1D4ED8),
                ),
                child: Row(
                  children: [
                    Expanded(child: _buildInfoItem("Token Number", "TK-042")),
                    Expanded(child: _buildInfoItem("Wait Time", "~15 mins")),
                    Expanded(child: _buildInfoItem("Room", "Dental Ops B")),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildSectionCard(
                isDark,
                title: "Vitals Summary",
                child: GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 4,
                  childAspectRatio: 2.5,
                  children: [
                    _buildInfoItem("BP", "120/80 mmHg"),
                    _buildInfoItem("Pulse", "72 bpm"),
                    _buildInfoItem("Temp", "98.6 °F"),
                    _buildInfoItem("SPO2", "98%"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    ();
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Colors.grey[400],
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildSectionCard(
    bool isDark, {
    required String title,
    Widget? action,
    required Widget child,
    EdgeInsets? padding,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isDark
                      ? Colors.white.withOpacity(0.05)
                      : const Color(0xFFF3F4F6),
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (action != null) action,
              ],
            ),
          ),
          Padding(padding: padding ?? const EdgeInsets.all(24), child: child),
        ],
      ),
    );
  }
}
