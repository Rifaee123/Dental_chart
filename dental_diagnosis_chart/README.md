# Dental Diagnosis Chart

A highly customizable dental diagnosis chart and tooth selection widget for Flutter.

## Features

- **Interactive Tooth Chart**: Select individual teeth or entire arches (Upper Left, Lower Right, etc.).
- **Surface Selection**: Paint specific surfaces of each tooth (Top, Bottom, Left, Right, Center).
- **Diagnosis List**: Automatically manage a list of diagnosis entries linked to selected teeth.
- **Customizable**: Configure primary colors, themes (Dark/Light), and asset paths.

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  dental_diagnosis_chart:
    path: ../path/to/dental_diagnosis_chart
```

## Usage

```dart
import 'package:dental_diagnosis_chart/dental_diagnosis_chart.dart';

// ...

DiagnosisChartUI(
  department: DentalDepartment(
    name: "General",
    fullName: "General Dentistry",
    description: "Standard Checkup",
    icon: Icons.medical_services,
    color: Colors.blue,
  ),
  onBack: () => Navigator.pop(context),
  primaryColor: Colors.blue,
)
```

## Assets

To display tooth graphics, you must provide PNG assets for each tooth (e.g., `T11.png` through `T48.png`). You can specify the path using the `toothAssetPrefix` property.
