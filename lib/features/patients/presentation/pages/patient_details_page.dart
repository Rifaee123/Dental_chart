import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import 'package:diagnosis_and_treatment/features/dashboard/presentation/widgets/sidebar.dart';
import '../widgets/department_selection_grid.dart';
import '../widgets/diagnosis_chart_ui.dart';
import 'package:diagnosis_and_treatment/features/patients/domain/entities/patient.dart';
import '../../../../core/widgets/section_bar_navigator copy/index.dart';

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
    return SectionBarNavigator(
      isVertical: true,
      tabsOnRight: true,
      isScrollable: true,
      scrollDirection: Axis.horizontal,
      physics: AlwaysScrollableScrollPhysics(),
      indicatorColor: AppColors.primary,
      backgroundColor: Colors.transparent,
      cardBackgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
      initialIndex: _tabOrder.indexOf(_activeTab),
      onTabChanged: (index) {
        if (mounted) {
          setState(() {
            _activeTab = _tabOrder[index];
          });
        }
      },
      items: [
        SectionBarItem(
          title: 'Profile',
          icon: Icons.person_rounded,
          screen: _buildPatientProfileView(isDark),
        ),
        SectionBarItem(
          title: 'Check-In',
          icon: Icons.login_rounded,
          screen: _buildCheckInView(isDark),
        ),
        SectionBarItem(
          title: 'History',
          icon: Icons.history_edu_rounded,
          screen: _buildMedicalHistoryView(isDark),
        ),
        SectionBarItem(
          title: 'Radiology',
          icon: Icons.description_rounded,
          screen: _buildRadiologyView(isDark),
        ),
        SectionBarItem(
          title: 'Rx',
          icon: Icons.medication_rounded,
          screen: _buildPrescriptionView(isDark),
        ),
        SectionBarItem(
          title: 'Billing',
          icon: Icons.receipt_long_rounded,
          screen: _buildBillingView(isDark),
        ),
        SectionBarItem(
          title: 'Diagnosis',
          icon: Icons.medical_services_rounded,
          screen: SingleChildScrollView(
            child: _buildDiagnosisAndTreatmentView(isDark),
          ),
        ),
        SectionBarItem(
          title: 'Labs',
          icon: Icons.biotech_rounded,
          screen: _buildLabReportsView(isDark),
        ),
      ],
    );
  }

  Widget _buildCheckInView(bool isDark) {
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
                action: const _StatusTag(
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
  }

  Widget _buildMedicalHistoryView(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: _buildSectionCard(
            isDark,
            title: "Long-term Conditions",
            child: Column(
              children: [
                _buildTimelineItem(
                  "Feb 2024",
                  "Diagnosis: Mild Periodontitis",
                  "Managed with deep cleaning.",
                ),
                _buildTimelineItem(
                  "Nov 2022",
                  "Extracted: Tooth #18",
                  "Impacted third molar.",
                ),
                _buildTimelineItem(
                  "May 2020",
                  "Root Canal: Tooth #26",
                  "Successful restoration.",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTimelineItem(String date, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              date,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                Text(
                  desc,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRadiologyView(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: _buildSectionCard(
            isDark,
            title: "Imaging & Scans",
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 3,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildXRayPlaceholder("OPG - Panoramic", "Mar 12, 2024"),
                _buildXRayPlaceholder("Bitewing Left", "Jan 10, 2024"),
                _buildXRayPlaceholder("CBCT Full Arch", "Dec 05, 2023"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildXRayPlaceholder(String label, String date) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.screenshot_monitor_rounded,
            color: Colors.white24,
            size: 40,
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            date,
            style: const TextStyle(color: Colors.white54, fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _buildPrescriptionView(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: _buildSectionCard(
            isDark,
            title: "Active Prescriptions",
            child: Column(
              children: [
                _buildMedicationRow(
                  "Amoxicillin 500mg",
                  "1 Tab - 3x Daily",
                  "3 Days left",
                ),
                const Divider(height: 32),
                _buildMedicationRow(
                  "Ibuprofen 400mg",
                  "As needed for pain",
                  "Refill available",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMedicationRow(String name, String dose, String status) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              dose,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
        _StatusTag(
          label: status,
          bg: const Color(0xFFF3F4F6),
          text: const Color(0xFF6B7280),
        ),
      ],
    );
  }

  Widget _buildBillingView(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: _buildSectionCard(
            isDark,
            title: "Invoices & Payments",
            child: DataTable(
              columns: const [
                DataColumn(label: _TableHeading("Inv #")),
                DataColumn(label: _TableHeading("Amount")),
                DataColumn(label: _TableHeading("Date")),
                DataColumn(label: _TableHeading("Status")),
              ],
              rows: [
                DataRow(
                  cells: [
                    DataCell(
                      Text(
                        "INV-9902",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const DataCell(Text("\$120.00")),
                    const DataCell(Text("Mar 12, 2024")),
                    const DataCell(
                      _StatusTag(
                        label: "Paid",
                        bg: Color(0xFFDCFCE7),
                        text: Color(0xFF15803D),
                      ),
                    ),
                  ],
                ),
                DataRow(
                  cells: [
                    DataCell(
                      Text(
                        "INV-9844",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const DataCell(Text("\$45.00")),
                    const DataCell(Text("Feb 15, 2024")),
                    const DataCell(
                      _StatusTag(
                        label: "Pending",
                        bg: Color(0xFFFEF9C3),
                        text: Color(0xFF854D0E),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabReportsView(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: _buildSectionCard(
            isDark,
            title: "Laboratory Results",
            child: Column(
              children: [
                _buildLabItem(
                  "Blood Panel (CBC)",
                  "Completed",
                  "Results normal, slight low iron.",
                ),
                const Divider(height: 32),
                _buildLabItem(
                  "Biopsy Report - L3 Area",
                  "Samples Sent",
                  "Expected response within 48 hours.",
                ),
              ],
            ),
          ),
        ),
      ),
    );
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

  Widget _buildPatientProfileView(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildGeneralInfoSection(isDark),
              const SizedBox(height: 24),
              _buildAnamnesisSection(isDark),
              const SizedBox(height: 24),
              _buildAppointmentHistorySection(isDark),
            ],
          ),
        ),
      ),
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

  Widget _buildGeneralInfoSection(bool isDark) {
    return _buildSectionCard(
      isDark,
      title: "General Information",
      action: TextButton(
        onPressed: () {},
        child: const Text(
          "Edit Info",
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 3,
        childAspectRatio: 3,
        children: [
          _buildInfoItem(
            "Full Name",
            widget.patient?.name ?? "Amanda Halvorson",
          ),
          _buildInfoItem("Patient ID", "#PT-8842"),
          _buildInfoItem("Contact Number", "+1 (555) 123-4567"),
          _buildInfoItem("Email Address", "amanda.hal@example.com"),
          _buildInfoItem("Date of Birth", "Oct 12, 1995"),
          _buildInfoItem("Blood Group", "O-Positive"),
        ],
      ),
    );
  }

  Widget _buildAnamnesisSection(bool isDark) {
    return _buildSectionCard(
      isDark,
      title: "Anamnesis",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "MEDICAL HISTORY",
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _StatusTag(
                label: "Penicillin Allergy",
                bg: Color(0xFFFEF2F2),
                text: Color(0xFFDC2626),
              ),
              _StatusTag(
                label: "Mild Asthma",
                bg: Color(0xFFFFF7ED),
                text: Color(0xFFC2410C),
              ),
              _StatusTag(
                label: "Hypertension",
                bg: Color(0xFFEFF6FF),
                text: Color(0xFF1D4ED8),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildInfoItem(
            "Family History",
            "History of Type 2 Diabetes (Maternal side).",
          ),
          const SizedBox(height: 16),
          _buildInfoItem(
            "Social History",
            "Non-smoker, occasional alcohol consumption. Active lifestyle.",
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentHistorySection(bool isDark) {
    return _buildSectionCard(
      isDark,
      title: "Appointment History",
      action: TextButton(
        onPressed: () {},
        child: const Text(
          "View All",
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      padding: EdgeInsets.zero,
      child: SizedBox(
        width: double.infinity,
        child: DataTable(
          columnSpacing: 32,
          horizontalMargin: 24,
          headingRowColor: WidgetStateProperty.all(
            isDark ? Colors.white.withOpacity(0.02) : const Color(0xFFF9FAFB),
          ),
          columns: const [
            DataColumn(label: _TableHeading("Date")),
            DataColumn(label: _TableHeading("Doctor")),
            DataColumn(label: _TableHeading("Treatment")),
            DataColumn(label: _TableHeading("Status")),
          ],
          rows: [
            _buildAppointmentRow(
              "Mar 12, 2024",
              "Dr. Sarah Smith",
              "Routine Checkup",
              "Completed",
            ),
            _buildAppointmentRow(
              "Feb 15, 2024",
              "Dr. Robert Chen",
              "Dental Cleaning",
              "Completed",
            ),
            _buildAppointmentRow(
              "Jan 10, 2024",
              "Dr. Sarah Smith",
              "Initial Consultation",
              "Completed",
            ),
          ],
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
}

class _StatusTag extends StatelessWidget {
  final String label;
  final Color bg;
  final Color text;

  const _StatusTag({required this.label, required this.bg, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: text,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _TableHeading extends StatelessWidget {
  final String label;
  const _TableHeading(this.label);

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: Colors.grey,
        letterSpacing: 1,
      ),
    );
  }
}
