import 'package:flutter/material.dart';
import '../models/diagnosis_model.dart';
import '../models/department_model.dart';
import 'tooth_chart.dart';

class DiagnosisChartUI extends StatefulWidget {
  final DentalDepartment department;
  final VoidCallback onBack;
  final Color primaryColor;
  final String? toothAssetPrefix;

  const DiagnosisChartUI({
    super.key,
    required this.department,
    required this.onBack,
    this.primaryColor = Colors.green,
    this.toothAssetPrefix,
  });

  @override
  State<DiagnosisChartUI> createState() => _DiagnosisChartUIState();
}

class _DiagnosisChartUIState extends State<DiagnosisChartUI> {
  final List<DiagnosisEntry> _entries = [];
  int _activeRowIndex = -1;
  String? _lastSelectedArea;

  void _addAreaToDiagnosis(String area) {
    setState(() {
      if (_activeRowIndex != -1 && _activeRowIndex < _entries.length) {
        if (!_entries[_activeRowIndex].areas.contains(area)) {
          _entries[_activeRowIndex].areas.add(area);
        }
      } else {
        _entries.add(DiagnosisEntry(areas: [area]));
        _activeRowIndex = -1;
      }
      _lastSelectedArea = area;
    });
  }

  void _addNewRow() {
    setState(() {
      _entries.add(DiagnosisEntry(areas: []));
      _activeRowIndex = _entries.length - 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final borderColor = isDark ? Colors.white10 : Colors.black12;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(context, isDark),
        const SizedBox(height: 32),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildChartLegend(isDark, surfaceColor, borderColor),
                  const SizedBox(height: 16),
                  ToothChart(
                    primaryColor: widget.primaryColor,
                    assetPrefix: widget.toothAssetPrefix,
                    onAreaSelected: (area) => _addAreaToDiagnosis(area),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 32),
            Expanded(
                flex: 1,
                child: _buildDiagnosisPanel(isDark, surfaceColor, borderColor)),
          ],
        ),
        const SizedBox(height: 48),
        _buildDiagnosisList(isDark),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: widget.onBack,
          child: Row(
            children: [
              Icon(Icons.arrow_back_rounded,
                  size: 16, color: widget.primaryColor),
              const SizedBox(width: 4),
              Text(
                "Back to Department Selection",
                style: TextStyle(
                    color: widget.primaryColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: widget.department.color.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(widget.department.icon,
                          color: widget.department.color, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "${widget.department.name} Diagnosis Chart",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
                Text(
                  widget.department.fullName,
                  style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                ),
              ],
            ),
            _buildActionButtons(isDark),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButtons(bool isDark) {
    return Row(
      children: [
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.history_rounded, size: 18),
          label: const Text("View History"),
          style: OutlinedButton.styleFrom(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
        ),
        const SizedBox(width: 12),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.save_rounded, size: 18, color: Colors.white),
          label: const Text("Save Diagnosis",
              style: TextStyle(color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.primaryColor,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildChartLegend(bool isDark, Color surfaceColor, Color borderColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildLegendItem("Healthy", Colors.grey[400]!),
          const SizedBox(width: 16),
          _buildLegendItem("Caries", Colors.red),
          const SizedBox(width: 16),
          _buildLegendItem("Restored", Colors.blue),
          const SizedBox(width: 16),
          _buildLegendItem("Missing", Colors.black),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildDiagnosisPanel(
      bool isDark, Color surfaceColor, Color borderColor) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Diagnosis Details",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          _buildDetailField(
              "Selected Area", _lastSelectedArea ?? "Not Selected"),
          const SizedBox(height: 16),
          _buildDetailField("Surface", "None"),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 24),
          Text("Conditions",
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[600])),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildConditionChip("Caries", Colors.red),
              _buildConditionChip("Pulpitis", Colors.orange),
              _buildConditionChip("Periodontitis", Colors.purple),
              _buildConditionChip("Calculus", Colors.amber),
              _buildConditionChip("Fracture", Colors.redAccent),
            ],
          ),
          const SizedBox(height: 32),
          const TextField(
            maxLines: 4,
            decoration: InputDecoration(
              hintText: "Add clinical notes...",
              border: OutlineInputBorder(),
              contentPadding: EdgeInsets.all(12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(),
            style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Colors.grey[500],
                letterSpacing: 0.5)),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildConditionChip(String label, Color color) {
    return FilterChip(
      label: Text(label),
      onSelected: (val) {},
      selected: false,
      backgroundColor: color.withOpacity(0.1),
      labelStyle:
          TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: color.withOpacity(0.2)),
      ),
    );
  }

  Widget _buildDiagnosisList(bool isDark) {
    final surfaceColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final borderColor = isDark ? Colors.white10 : Colors.black12;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "DIAGNOSIS ENTRIES",
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                  letterSpacing: 1.2),
            ),
            ElevatedButton.icon(
              onPressed: _addNewRow,
              icon: const Icon(Icons.add, size: 18, color: Colors.white),
              label: const Text("Add New Row",
                  style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.primaryColor,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildListHeader(),
        const SizedBox(height: 16),
        if (_entries.isEmpty)
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
                color: surfaceColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: borderColor)),
            child: const Center(
              child: Text(
                  "Select a tooth from the chart to add a diagnosis entry.",
                  style: TextStyle(color: Colors.grey)),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _entries.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) =>
                _buildDiagnosisRow(index, isDark, surfaceColor, borderColor),
          ),
      ],
    );
  }

  Widget _buildListHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(flex: 2, child: _buildHeaderText("Teeth/Area")),
          Expanded(
              flex: 3,
              child: _buildHeaderText("Examination Finding/Condition")),
          Expanded(flex: 2, child: _buildHeaderText("Duration")),
          Expanded(flex: 3, child: _buildHeaderText("Notes")),
          const SizedBox(width: 80),
        ],
      ),
    );
  }

  Widget _buildHeaderText(String text) {
    return Text(text,
        style: const TextStyle(
            fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey));
  }

  Widget _buildDiagnosisRow(
      int index, bool isDark, Color surfaceColor, Color borderColor) {
    final entry = _entries[index];
    final isSelected = _activeRowIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _activeRowIndex = (_activeRowIndex == index) ? -1 : index;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:
              isSelected ? widget.primaryColor.withOpacity(0.05) : surfaceColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
              color: isSelected
                  ? widget.primaryColor.withOpacity(0.5)
                  : borderColor),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Wrap(
                spacing: 4,
                runSpacing: 4,
                children: [
                  if (entry.areas.isEmpty)
                    const Text("Select Area...",
                        style: TextStyle(color: Colors.grey, fontSize: 13)),
                  ...entry.areas.map(
                    (area) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                          color: isDark ? Colors.grey[800] : Colors.grey[100],
                          borderRadius: BorderRadius.circular(4)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(area,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 12)),
                          const SizedBox(width: 4),
                          GestureDetector(
                            onTap: () =>
                                setState(() => entry.areas.remove(area)),
                            child: const Icon(Icons.close,
                                size: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 3,
              child: _buildTextField(
                  hint: "Select Condition",
                  onChanged: (v) => entry.condition = v,
                  suffixIcon: const Icon(Icons.keyboard_arrow_down, size: 20)),
            ),
            const SizedBox(width: 16),
            Expanded(
                flex: 2,
                child: _buildTextField(
                    hint: "Duration", onChanged: (v) => entry.duration = v)),
            const SizedBox(width: 16),
            Expanded(
                flex: 3,
                child: _buildTextField(
                    hint: "Notes", onChanged: (v) => entry.notes = v)),
            const SizedBox(width: 16),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _entries.removeAt(index);
                      if (_activeRowIndex >= _entries.length)
                        _activeRowIndex = _entries.length - 1;
                    });
                  },
                  icon: const Icon(Icons.delete_outline_rounded,
                      color: Colors.redAccent, size: 20),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (_activeRowIndex == index) _activeRowIndex = -1;
                      _addNewRow();
                    });
                  },
                  icon: Icon(Icons.add_rounded,
                      color: widget.primaryColor, size: 20),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
      {required String hint,
      required Function(String) onChanged,
      Widget? suffixIcon}) {
    return TextField(
      onChanged: onChanged,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
        suffixIcon: suffixIcon,
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey[300]!)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey[300]!)),
      ),
    );
  }
}
