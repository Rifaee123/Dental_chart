class DiagnosisEntry {
  final List<String> areas;
  String condition;
  String duration;
  String notes;

  DiagnosisEntry({
    required this.areas,
    this.condition = '',
    this.duration = '',
    this.notes = '',
  });
}
