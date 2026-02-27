import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../widgets/sidebar.dart';
import '../widgets/stat_card.dart';
import '../widgets/appointment_table.dart';
import '../widgets/waiting_queue.dart';
import '../widgets/revenue_chart.dart';
import '../widgets/quick_actions.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Sidebar(
            selectedIndex: _selectedIndex,
            onItemSelected: (index) {
              if (index == 1) {
                Navigator.of(context).pushReplacementNamed('/patients');
              } else if (index != 0) {
                setState(() => _selectedIndex = index);
              }
            },
          ),
          Expanded(
            child: Column(
              children: [
                _buildHeader(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isSmallScreen = constraints.maxWidth < 1000;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildGreeting(context),
                            const SizedBox(height: 24),
                            _buildStatsGrid(constraints.maxWidth),
                            const SizedBox(height: 24),
                            if (isSmallScreen)
                              Column(
                                children: const [
                                  AppointmentTable(),
                                  SizedBox(height: 24),
                                  WaitingQueue(),
                                  SizedBox(height: 24),
                                  QuickActions(),
                                ],
                              )
                            else
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Expanded(
                                    flex: 3,
                                    child: AppointmentTable(),
                                  ),
                                  const SizedBox(width: 24),
                                  Expanded(
                                    flex: 2,
                                    child: Column(
                                      children: const [
                                        WaitingQueue(),
                                        SizedBox(height: 24),
                                        QuickActions(),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            const SizedBox(height: 24),
                            const RevenueChart(),
                            const SizedBox(height: 24),
                            const Center(
                              child: Text(
                                "© 2024 DentsSoftware Hospital Management System. All rights reserved.",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
          ),
        ),
      ),
      child: Row(
        children: [
          if (screenWidth > 800)
            Expanded(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 400),
                height: 40,
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isDark
                        ? AppColors.borderDark
                        : AppColors.borderLight,
                  ),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Search Patients...",
                    hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      size: 20,
                      color: Colors.grey,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
            )
          else
            const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 16),
          if (screenWidth > 1100) ...[
            _buildHeaderButton(
              Icons.add,
              "New Patient",
              AppColors.primary,
              Colors.white,
            ),
            const SizedBox(width: 12),
            _buildHeaderButton(
              Icons.event_note_rounded,
              "Quick Appointment",
              Colors.transparent,
              AppColors.primary,
              isOutlined: true,
            ),
          ] else if (screenWidth > 600) ...[
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.add_circle, color: AppColors.primary),
              tooltip: "New Patient",
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.event_note, color: AppColors.primary),
              tooltip: "Quick Appointment",
            ),
          ],
          const Spacer(),
          VerticalDivider(
            color: isDark ? AppColors.borderDark : AppColors.borderLight,
            indent: 20,
            endIndent: 20,
          ),
          const SizedBox(width: 16),
          _buildIconButton(Icons.notifications_none_rounded, hasBadge: true),
          const SizedBox(width: 8),
          _buildIconButton(Icons.settings_outlined),
        ],
      ),
    );
  }

  Widget _buildHeaderButton(
    IconData icon,
    String label,
    Color bg,
    Color text, {
    bool isOutlined = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: isOutlined ? Border.all(color: AppColors.borderLight) : null,
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: text),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: text,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton(IconData icon, {bool hasBadge = false}) {
    return Stack(
      children: [
        IconButton(
          icon: Icon(icon, color: Colors.grey[600]),
          onPressed: () {},
        ),
        if (hasBadge)
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
                border: Border.fromBorderSide(
                  BorderSide(color: Colors.white, width: 1),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildGreeting(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Good Morning, Dr. Smith",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: isDark ? AppColors.textDark : AppColors.textLight,
          ),
        ),
        Text(
          "Here's what's happening at the clinic today.",
          style: TextStyle(
            fontSize: 16,
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(double maxWidth) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: maxWidth > 1200 ? 4 : (maxWidth > 700 ? 2 : 1),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: maxWidth > 1400
          ? 2.5
          : (maxWidth > 1200 ? 2.0 : (maxWidth > 700 ? 2.5 : 3.5)),
      children: const [
        StatCard(
          title: "Today's Appointments",
          value: "24",
          trend: "+12% vs yest.",
          icon: Icons.calendar_today_rounded,
          iconBgColor: Color(0xFFE0F2FE),
          iconColor: Color(0xFF0EA5E9),
        ),
        StatCard(
          title: "New Registrations",
          value: "8",
          trend: "+2 new",
          icon: Icons.person_add_rounded,
          iconBgColor: Color(0xFFF3E8FF),
          iconColor: Color(0xFF9333EA),
        ),
        StatCard(
          title: "Total Revenue",
          value: "\$4,250",
          trend: "Today's earnings",
          icon: Icons.attach_money_rounded,
          iconBgColor: Color(0xFFDCFCE7),
          iconColor: Color(0xFF16A34A),
        ),
        StatCard(
          title: "Pending Reports",
          value: "3",
          trend: "Needs attention",
          icon: Icons.assignment_late_rounded,
          iconBgColor: Color(0xFFFFEDD5),
          iconColor: Color(0xFFEA580C),
          isPositive: false,
        ),
      ],
    );
  }
}
