import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

enum ToothSurface { top, bottom, left, right, center }

class ToothState {
  final int number;
  final Set<ToothSurface> selectedSurfaces;
  bool isSelected;

  ToothState({
    required this.number,
    Set<ToothSurface>? selectedSurfaces,
    this.isSelected = false,
  }) : selectedSurfaces = selectedSurfaces ?? {};
}

class ToothChart extends StatefulWidget {
  final Function(String)? onAreaSelected;
  const ToothChart({super.key, this.onAreaSelected});

  @override
  State<ToothChart> createState() => _ToothChartState();
}

class _ToothChartState extends State<ToothChart> {
  late Map<int, ToothState> _teeth;
  bool _upperLeftSelected = false;
  bool _upperRightSelected = false;
  bool _upperFullSelected = false;
  bool _lowerLeftSelected = false;
  bool _lowerRightSelected = false;
  bool _lowerFullSelected = false;
  bool _fullMouthSelected = false;

  final List<int> upperLeft = [18, 17, 16, 15, 14, 13, 12, 11];
  final List<int> upperRight = [21, 22, 23, 24, 25, 26, 27, 28];
  final List<int> lowerLeft = [48, 47, 46, 45, 44, 43, 42, 41];
  final List<int> lowerRight = [31, 32, 33, 34, 35, 36, 37, 38];

  @override
  void initState() {
    super.initState();
    _teeth = {};
    for (var n in [...upperLeft, ...upperRight, ...lowerLeft, ...lowerRight]) {
      _teeth[n] = ToothState(number: n);
    }
  }

  void _toggleGroup(List<int> numbers, bool selected, String label) {
    setState(() {
      for (var n in numbers) {
        _teeth[n]!.isSelected = selected;
      }
      if (selected && widget.onAreaSelected != null) {
        widget.onAreaSelected!(label);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: SizedBox(
            width: 800, // Fixed width for the chart content
            child: Column(
              children: [
                // Upper Arch Selection Row
                _buildSelectionHeader(
                  context,
                  leftLabel: "Upper Left",
                  leftValue: _upperLeftSelected,
                  onLeftChanged: (v) {
                    setState(() => _upperLeftSelected = v!);
                    _toggleGroup(upperLeft, v!, "Upper Left");
                  },
                  centerValue: _upperFullSelected,
                  onCenterChanged: (v) {
                    setState(() => _upperFullSelected = v!);
                    _toggleGroup(
                      [...upperLeft, ...upperRight],
                      v!,
                      "Upper Arch",
                    );
                  },
                  rightLabel: "Upper Right",
                  rightValue: _upperRightSelected,
                  onRightChanged: (v) {
                    setState(() => _upperRightSelected = v!);
                    _toggleGroup(upperRight, v!, "Upper Right");
                  },
                ),
                const SizedBox(height: 16),
                // Upper Arch Teeth
                _buildToothRow(
                  _buildToothGroup(
                    upperLeft,
                    _upperLeftSelected ||
                        _upperFullSelected ||
                        _fullMouthSelected,
                    false,
                  ),
                  _buildToothGroup(
                    upperRight,
                    _upperRightSelected ||
                        _upperFullSelected ||
                        _fullMouthSelected,
                    false,
                  ),
                ),

                // Center Full Mouth Toggle
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Checkbox(
                        value: _fullMouthSelected,
                        onChanged: (v) {
                          setState(() => _fullMouthSelected = v!);
                          _toggleGroup(_teeth.keys.toList(), v!, "Full Mouth");
                        },
                        activeColor: AppColors.primary,
                      ),
                      const Text(
                        "Full Mouth",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                // Lower Arch Teeth
                _buildToothRow(
                  _buildToothGroup(
                    lowerLeft,
                    _lowerLeftSelected ||
                        _lowerFullSelected ||
                        _fullMouthSelected,
                    true,
                  ),
                  _buildToothGroup(
                    lowerRight,
                    _lowerRightSelected ||
                        _lowerFullSelected ||
                        _fullMouthSelected,
                    true,
                  ),
                ),
                const SizedBox(height: 16),
                // Lower Arch Selection Row
                _buildSelectionHeader(
                  context,
                  leftLabel: "Lower Left",
                  leftValue: _lowerLeftSelected,
                  onLeftChanged: (v) {
                    setState(() => _lowerLeftSelected = v!);
                    _toggleGroup(lowerLeft, v!, "Lower Left");
                  },
                  centerValue: _lowerFullSelected,
                  onCenterChanged: (v) {
                    setState(() => _lowerFullSelected = v!);
                    _toggleGroup(
                      [...lowerLeft, ...lowerRight],
                      v!,
                      "Lower Arch",
                    );
                  },
                  rightLabel: "Lower Right",
                  rightValue: _lowerRightSelected,
                  onRightChanged: (v) {
                    setState(() => _lowerRightSelected = v!);
                    _toggleGroup(lowerRight, v!, "Lower Right");
                  },
                  isLower: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToothRow(Widget leftGroup, Widget rightGroup) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [leftGroup, const SizedBox(width: 8), rightGroup],
    );
  }

  Widget _buildSelectionHeader(
    BuildContext context, {
    required String leftLabel,
    required bool leftValue,
    required ValueChanged<bool?> onLeftChanged,
    required bool centerValue,
    required ValueChanged<bool?> onCenterChanged,
    required String rightLabel,
    required bool rightValue,
    required ValueChanged<bool?> onRightChanged,
    bool isLower = false,
  }) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Checkbox(
                value: leftValue,
                onChanged: onLeftChanged,
                activeColor: AppColors.primary,
              ),
              Text(
                leftLabel,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Checkbox(
          value: centerValue,
          onChanged: onCenterChanged,
          activeColor: AppColors.primary,
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                rightLabel,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Checkbox(
                value: rightValue,
                onChanged: onRightChanged,
                activeColor: AppColors.primary,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildToothGroup(List<int> numbers, bool isSelected, bool isLower) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primary.withOpacity(0.05)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected
              ? AppColors.primary.withOpacity(0.3)
              : Colors.transparent,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: numbers
            .map(
              (n) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: ToothItem(
                  state: _teeth[n]!,
                  isLower: isLower,
                  onSurfaceTap: (surface) {
                    setState(() {
                      if (_teeth[n]!.selectedSurfaces.contains(surface)) {
                        _teeth[n]!.selectedSurfaces.remove(surface);
                      } else {
                        _teeth[n]!.selectedSurfaces.add(surface);
                      }
                    });
                  },
                  onToothTap: () {
                    setState(() {
                      _teeth[n]!.isSelected = !_teeth[n]!.isSelected;
                    });
                    if (_teeth[n]!.isSelected &&
                        widget.onAreaSelected != null) {
                      widget.onAreaSelected!("T$n");
                    }
                  },
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class ToothItem extends StatelessWidget {
  final ToothState state;
  final bool isLower;
  final Function(ToothSurface) onSurfaceTap;
  final VoidCallback onToothTap;

  const ToothItem({
    super.key,
    required this.state,
    this.isLower = false,
    required this.onSurfaceTap,
    required this.onToothTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!isLower) ...[
          _buildToothGraphic(isDark),
          const SizedBox(height: 8),
          _buildToothNumber(isDark),
          const SizedBox(height: 12),
          _buildSurfaces(),
        ] else ...[
          _buildSurfaces(),
          const SizedBox(height: 12),
          _buildToothNumber(isDark),
          const SizedBox(height: 8),
          _buildToothGraphic(isDark),
        ],
      ],
    );
  }

  String _getToothAsset(int number) {
    int assetNumber = number;
    // Map 21-28 to 11-18
    if (number >= 21 && number <= 28) {
      assetNumber = number - 10;
    }
    // Map 31-38 to 41-48
    if (number >= 31 && number <= 38) {
      assetNumber = number + 10;
    }
    return 'assets/teeth/T$assetNumber.png';
  }

  Widget _buildToothGraphic(bool isDark) {
    return GestureDetector(
      onTap: onToothTap,
      child: Container(
        width: 44,
        height: 60,
        decoration: BoxDecoration(
          color: isDark ? Colors.grey[800] : Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
          border: state.isSelected
              ? Border.all(color: AppColors.primary, width: 2)
              : Border.all(color: Colors.transparent),
        ),
        child: Center(
          child: Opacity(
            opacity: isDark ? 0.8 : 1.0,
            child: Image.asset(
              _getToothAsset(state.number),
              width: 32,
              height: 48,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.hexagon_outlined,
                color: Colors.grey[400],
                size: 24,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToothNumber(bool isDark) {
    return Text(
      state.number.toString(),
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: state.isSelected
            ? AppColors.primary
            : (isDark ? Colors.grey[400] : Colors.grey[600]),
      ),
    );
  }

  Widget _buildSurfaces() {
    return Container(
      width: 40,
      height: 40,
      child: CustomPaint(
        painter: SurfacePainter(
          selectedSurfaces: state.selectedSurfaces,
          isDark: false, // Will calculate from Theme
        ),
        child: GestureDetector(
          onTapDown: (details) {
            final surface = _determineSurface(details.localPosition, 40);
            if (surface != null) onSurfaceTap(surface);
          },
        ),
      ),
    );
  }

  ToothSurface? _determineSurface(Offset pos, double size) {
    final center = size / 2;
    final x = pos.dx;
    final y = pos.dy;

    // Distance from center
    final dx = x - center;
    final dy = y - center;
    final distance = math.sqrt(dx * dx + dy * dy);

    // If outside the overall circle
    if (distance > center) return null;

    // Central circle
    if (distance < size * 0.25) {
      return ToothSurface.center;
    }

    // Determine angle in radians (-PI to PI)
    final angle = math.atan2(dy, dx);
    final degree = angle * 180 / math.pi;

    // Segments based on angle
    if (degree >= -135 && degree < -45) return ToothSurface.top;
    if (degree >= -45 && degree < 45) return ToothSurface.right;
    if (degree >= 45 && degree < 135) return ToothSurface.bottom;
    if (degree >= 135 || degree < -135) return ToothSurface.left;

    return null;
  }
}

class SurfacePainter extends CustomPainter {
  final Set<ToothSurface> selectedSurfaces;
  final bool isDark;

  SurfacePainter({required this.selectedSurfaces, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = Colors.grey[400]!;

    final fillPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = AppColors.primary;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final innerRadius = size.width * 0.25;

    // Outer Circle
    canvas.drawCircle(center, radius, paint);

    // Inner Circle
    if (selectedSurfaces.contains(ToothSurface.center)) {
      canvas.drawCircle(center, innerRadius, fillPaint);
    }
    canvas.drawCircle(center, innerRadius, paint);

    // Diagonal Lines
    const angles = [-135.0, -45.0, 45.0, 135.0];
    for (final angleDeg in angles) {
      final angleRad = angleDeg * math.pi / 180;
      canvas.drawLine(
        Offset(
          center.dx + innerRadius * math.cos(angleRad),
          center.dy + innerRadius * math.sin(angleRad),
        ),
        Offset(
          center.dx + radius * math.cos(angleRad),
          center.dy + radius * math.sin(angleRad),
        ),
        paint,
      );
    }

    // Fill Arcs
    if (selectedSurfaces.contains(ToothSurface.top)) {
      _drawArcSegment(canvas, center, innerRadius, radius, -135, 90, fillPaint);
    }
    if (selectedSurfaces.contains(ToothSurface.right)) {
      _drawArcSegment(canvas, center, innerRadius, radius, -45, 90, fillPaint);
    }
    if (selectedSurfaces.contains(ToothSurface.bottom)) {
      _drawArcSegment(canvas, center, innerRadius, radius, 45, 90, fillPaint);
    }
    if (selectedSurfaces.contains(ToothSurface.left)) {
      _drawArcSegment(canvas, center, innerRadius, radius, 135, 90, fillPaint);
    }
  }

  void _drawArcSegment(
    Canvas canvas,
    Offset center,
    double innerRadius,
    double outerRadius,
    double startAngleDeg,
    double sweepAngleDeg,
    Paint paint,
  ) {
    final path = Path();
    final startAngleRad = startAngleDeg * math.pi / 180;
    final sweepAngleRad = sweepAngleDeg * math.pi / 180;

    path.arcTo(
      Rect.fromCircle(center: center, radius: outerRadius),
      startAngleRad,
      sweepAngleRad,
      true,
    );
    path.arcTo(
      Rect.fromCircle(center: center, radius: innerRadius),
      startAngleRad + sweepAngleRad,
      -sweepAngleRad,
      false,
    );
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
