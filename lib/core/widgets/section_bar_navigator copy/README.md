# Section Bar Navigator

A dynamic and reusable section bar widget for Flutter that mimics a premium tab-based navigation system.

## Features

- **Icon + Text Tabs**: Each tab displays an icon and a title.
- **Pill Indicator**: A modern pill-shaped indicator with smooth animations.
- **Dynamic Content**: Automatically handles `TabController` and `TabBarView`.
- **Customizable**: Control colors, height, border radius, and margins.
- **Responsive**: Adjusts icon/font sizes for smaller screens.

## Usage

```dart
import 'package:your_project/core/widgets/section_bar_navigator/index.dart';

SectionBarNavigator(
  items: [
    SectionBarItem(
      title: 'Home',
      icon: Icons.home,
      screen: HomeScreen(),
    ),
    SectionBarItem(
      title: 'Settings',
      icon: Icons.settings,
      screen: SettingsScreen(),
    ),
  ],
  indicatorColor: Colors.blue,
  onTabChanged: (index) => print('Tab changed to $index'),
)
```

## Properties

| Property | Description | Default |
|----------|-------------|---------|
| `items` | List of `SectionBarItem` objects | Required |
| `controller` | Optional external `TabController` | `null` |
| `backgroundColor` | Color of the outer container | `Colors.white` |
| `cardBackgroundColor` | Color of the bar background | `Colors.grey.shade100` |
| `indicatorColor` | Color of the active tab indicator | `Theme.primaryColor` |
| `height` | Height of the tab bar | `36` |
| `borderRadius` | Curvature of the bar and indicator | `25` |
| `onTabChanged` | Callback when a tab is selected | `null` |
