import 'package:diagnosis_and_treatment/core/widgets/index_bar/index_bar_widget.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import 'package:diagnosis_and_treatment/features/dashboard/presentation/widgets/sidebar.dart';
import '../widgets/department_selection_grid.dart';
import '../widgets/diagnosis_chart_ui.dart';
import 'package:diagnosis_and_treatment/features/patients/domain/entities/patient.dart';

class PatientDetailsPage extends StatefulWidget {
  final Patient? patient;
  const PatientDetailsPage({super.key, this.patient});

  @override
  State<PatientDetailsPage> createState() => _PatientDetailsPageState();
}

class _PatientDetailsPageState extends State<PatientDetailsPage> {
  final int _selectedIndex = 1;
  bool _isSidebarCollapsed = false;
  String _activeTab =
      "DT"; // PD: Details, DT: Diagnosis, LR: Reports, CI: CheckIn, MH: History, RD: Radiology, RX: Prescription, BL: Billing
  Department? _selectedDepartment;
  final List<String> _tabOrder = [
    "PD",
    "CI",
    "MH",
    "RD",
    "RX",
    "BL",
    "DT",
    "LR",
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0F172A)
          : const Color(0xFFF3F4F6),
      body: Row(
        children: [
          // Left Global App Sidebar
          Sidebar(
            selectedIndex: _selectedIndex,
            isCollapsed: _isSidebarCollapsed,
            showClinical: false,
            onToggleCollapse: () =>
                setState(() => _isSidebarCollapsed = !_isSidebarCollapsed),
            onItemSelected: (index) {
              if (index == 0)
                Navigator.of(context).pushReplacementNamed('/dashboard');
              if (index == 1)
                Navigator.of(context).pushReplacementNamed('/patients');
            },
          ),

          // Main Content
          Expanded(
            child: Column(
              children: [
                // Top Green Medical Header
                _buildMockupHeader(),

                Expanded(child: _buildMainContentArea(isDark)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMockupHeader() {
    return Container(
      height: 64,
      color: AppColors.primary,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          const Spacer(),
          Text(
            "${widget.patient?.name ?? 'Amanda Halvorson'} • ${widget.patient?.gender ?? 'Female'} • ${widget.patient?.age ?? '28'} Years",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          Row(
            children: [
              _buildHeaderIcon(Icons.print_rounded),
              _buildHeaderIcon(Icons.share_rounded),
              _buildHeaderIcon(Icons.more_vert_rounded),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon(IconData icon) {
    return IconButton(
      icon: Icon(icon, color: Colors.white.withOpacity(0.8), size: 20),
      onPressed: () {},
    );
  }

  Widget _buildMainContentArea(bool isDark) {
    return HomeScreen();
  }

  Widget _buildLabItem(String test, String status, String note) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.biotech_rounded, color: AppColors.primary),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    test,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    status,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                note,
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionPlaceholder(bool isDark, String tab) {
    String title = "";
    IconData icon = Icons.info_outline_rounded;

    switch (tab) {
      case "CI":
        title = "Patient Check-In";
        icon = Icons.login_rounded;
        break;
      case "MH":
        title = "Medical History";
        icon = Icons.history_edu_rounded;
        break;
      case "RD":
        title = "Radiology & Documentation";
        icon = Icons.description_rounded;
        break;
      case "RX":
        title = "E-Prescription";
        icon = Icons.medication_rounded;
        break;
      case "BL":
        title = "Billing & Invoices";
        icon = Icons.receipt_long_rounded;
        break;
      case "LR":
        title = "Laboratory Reports";
        icon = Icons.biotech_rounded;
        break;
      default:
        title = "Section Under Development";
        icon = Icons.construction_rounded;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80, color: Colors.grey.withOpacity(0.3)),
          const SizedBox(height: 24),
          Text(
            title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "This section is currently being integrated into the clinical portal.",
            style: TextStyle(color: Colors.grey.withOpacity(0.4)),
          ),
        ],
      ),
    );
  }

  Widget _buildDiagnosisAndTreatmentView(bool isDark) {
    if (_selectedDepartment == null) {
      return Padding(
        padding: const EdgeInsets.all(32),
        child: DepartmentSelectionGrid(
          onBack: () => setState(() {
            _activeTab = "PD";
            _selectedDepartment = null;
          }),
          onSelect: (dept) => setState(() => _selectedDepartment = dept),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(32),
      child: DiagnosisChartUI(
        department: _selectedDepartment!,
        onBack: () => setState(() => _selectedDepartment = null),
      ),
    );
  }

  Widget _buildRightSidebar(bool isDark) {
    return Container(
      width: 80,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        border: Border(
          left: BorderSide(
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : const Color(0xFFE5E7EB),
          ),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    Container(
                      height: 64,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: isDark
                                ? Colors.white.withOpacity(0.1)
                                : const Color(0xFFF3F4F6),
                          ),
                        ),
                      ),
                      child: const Text(
                        "DS",
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildRoundActionCircle(
                      "PT",
                      const Color(0xFFE0F2FE),
                      const Color(0xFF0369A1),
                      _activeTab == "PD",
                      () => setState(() => _activeTab = "PD"),
                    ),
                    _buildRoundActionCircle(
                      "CI",
                      const Color(0xFFF3E8FF),
                      const Color(0xFF7E22CE),
                      _activeTab == "CI",
                      () => setState(() => _activeTab = "CI"),
                    ),
                    _buildRoundActionCircle(
                      "MH",
                      const Color(0xFFE0E7FF),
                      const Color(0xFF4338CA),
                      _activeTab == "MH",
                      () => setState(() => _activeTab = "MH"),
                    ),
                    _buildRoundActionCircle(
                      "RD",
                      const Color(0xFFFEF3C7),
                      const Color(0xFFB45309),
                      _activeTab == "RD",
                      () => setState(() => _activeTab = "RD"),
                    ),
                    _buildRoundActionCircle(
                      "RX",
                      const Color(0xFFFEE2E2),
                      const Color(0xFFB91C1C),
                      _activeTab == "RX",
                      () => setState(() => _activeTab = "RX"),
                    ),
                    _buildRoundActionCircle(
                      "BL",
                      const Color(0xFFD1FAE5),
                      const Color(0xFF047857),
                      _activeTab == "BL",
                      () => setState(() => _activeTab = "BL"),
                    ),
                    const Spacer(),
                    _buildRoundActionCircle(
                      "PD",
                      const Color(0xFFE0F2FE),
                      const Color(0xFF0369A1),
                      _activeTab == "PD",
                      () {
                        setState(() {
                          _activeTab = "PD";
                          _selectedDepartment = null;
                        });
                      },
                    ),
                    _buildRoundActionCircle(
                      "DT",
                      const Color(0xFF4CAF50),
                      Colors.white,
                      _activeTab == "DT",
                      () => setState(() => _activeTab = "DT"),
                    ),
                    _buildRoundActionCircle(
                      "LR",
                      const Color(0xFFFFF7ED),
                      const Color(0xFFC2410C),
                      _activeTab == "LR",
                      () => setState(() => _activeTab = "LR"),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRoundActionCircle(
    String label,
    Color bg,
    Color text,
    bool isActive,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? bg : bg.withOpacity(0.3),
          shape: BoxShape.circle,
          border: isActive
              ? Border.all(color: text.withOpacity(0.5), width: 2)
              : null,
          boxShadow: [
            if (isActive)
              BoxShadow(
                color: text.withOpacity(0.2),
                blurRadius: 10,
                spreadRadius: 1,
              ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? text : text.withOpacity(0.6),
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  DataRow _buildAppointmentRow(
    String date,
    String doctor,
    String treatment,
    String status,
  ) {
    return DataRow(
      cells: [
        DataCell(
          Text(date, style: const TextStyle(fontWeight: FontWeight.w500)),
        ),
        DataCell(Text(doctor)),
        DataCell(Text(treatment)),
        DataCell(
          Text(
            status,
            style: const TextStyle(
              color: Color(0xFF22C55E),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
