import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'section_bar_model.dart';

class SectionBarNavigator extends StatefulWidget {
  final List<SectionBarItem> items;
  final TabController? controller; // Optional external controller
  final Color? backgroundColor;
  final Color? cardBackgroundColor;
  final Color? indicatorColor;
  final Color? selectedLabelColor;
  final Color? unselectedLabelColor;
  final double height;
  final EdgeInsetsGeometry margin;
  final double borderRadius;
  final int initialIndex;
  final Function(int)? onTabChanged;
  final bool isScrollable;
  final bool isVertical;
  final bool tabsOnRight;
  final Axis scrollDirection;
  final ScrollPhysics? physics;

  const SectionBarNavigator({
    super.key,
    required this.items,
    this.controller,
    this.backgroundColor,
    this.cardBackgroundColor,
    this.indicatorColor,
    this.selectedLabelColor,
    this.unselectedLabelColor,
    this.height = 36,
    this.margin = const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    this.borderRadius = 25,
    this.initialIndex = 0,
    this.onTabChanged,
    this.isScrollable = true,
    this.isVertical = false,
    this.tabsOnRight = false,
    this.scrollDirection = Axis.horizontal,
    this.physics,
  });

  @override
  State<SectionBarNavigator> createState() => SectionBarNavigatorState();
}

class SectionBarNavigatorState extends State<SectionBarNavigator>
    with SingleTickerProviderStateMixin {
  TabController? _internalController;
  TabController get _tabController => widget.controller ?? _internalController!;
  PageController? _pageController;
  ScrollController? _tabRailController;

  static List<String> _generateTags(List<SectionBarItem> items) {
    final List<String> tags = [];
    final Set<String> seen = {};
    for (var item in items) {
      String tag = item.title.substring(0, 1).toUpperCase();
      if (item.title.split(' ').length > 1) {
        tag = item.title
            .split(' ')
            .take(2)
            .map((s) => s.isNotEmpty ? s[0].toUpperCase() : '')
            .join();
      }
      // Ensure local uniqueness if possible
      if (seen.contains(tag)) {
        tag = item.title.substring(0, 2).toUpperCase();
      }
      seen.add(tag);
      tags.add(tag);
    }
    return tags;
  }

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TabController(
        length: widget.items.length,
        vsync: this,
        initialIndex: widget.initialIndex,
      );
    }
    _pageController = PageController(initialPage: widget.initialIndex);
    _tabRailController = ScrollController();
    _tabController.addListener(_handleTabChange);

    // Initial centering
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _centerTab(widget.initialIndex, animate: false);
    });
  }

  void _centerTab(int index, {bool animate = true}) {
    if (_tabRailController == null || !_tabRailController!.hasClients) return;

    const double itemHeight = 64.0; // item (52) + margin (12)
    // We want the item's center to be at viewport center
    // However, the SectionBarNavigator might not be full screen height.
    // Let's assume it occupies its parent's height.
    final double targetOffset = (index * itemHeight);

    if (animate) {
      _tabRailController!.animateTo(
        targetOffset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    } else {
      _tabRailController!.jumpTo(targetOffset);
    }
  }

  // Interaction Logic from User request
  Timer? _hideOverlayTimer;
  double _overlayOpacity = 0;
  String? _hoveredTitle;

  void _showHint(String title) {
    if (mounted) {
      setState(() {
        _hoveredTitle = title;
        _overlayOpacity = 1.0;
      });
    }

    _hideOverlayTimer?.cancel();
    _hideOverlayTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _overlayOpacity = 0.0;
        });
      }
    });
  }

  int _lastIndex = -1;

  void _handleTabChange() {
    if (_tabController.index != _lastIndex) {
      _lastIndex = _tabController.index;
      widget.onTabChanged?.call(_lastIndex);

      // Sync PageView if index changed via TabBar tap
      if (_pageController != null && _pageController!.hasClients) {
        if (_pageController!.page?.round() != _lastIndex) {
          _pageController!.animateToPage(
            _lastIndex,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      }

      // Add Haptic feedback on change
      HapticFeedback.lightImpact();
      // Show hint bubble
      _showHint(widget.items[_lastIndex].title);
      // Center the tab
      _centerTab(_lastIndex);
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChange);
    _tabRailController?.dispose();
    _internalController?.dispose();
    _pageController?.dispose();
    super.dispose();
  }

  /// Public method to animate to a specific tab
  void animateTo(int index) {
    _tabController.animateTo(index);
    _pageController?.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    HapticFeedback.mediumImpact();
    _showHint(widget.items[index].title);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSmallScreen = MediaQuery.of(context).size.width < 400;

    if (widget.isVertical) {
      return Row(
        children: [
          if (!widget.tabsOnRight)
            Stack(
              clipBehavior: Clip.none,
              children: [
                _buildVerticalTabs(
                  theme,
                  isSmallScreen,
                  isDark: theme.brightness == Brightness.dark,
                ),
                if (_hoveredTitle != null)
                  Positioned(
                    left: 72,
                    top: MediaQuery.of(context).size.height / 2 - 100,
                    child: _SectionHintOverlay(
                      text: _hoveredTitle!,
                      color: widget.indicatorColor ?? theme.primaryColor,
                      opacity: _overlayOpacity,
                      isTabsOnRight: false,
                    ),
                  ),
              ],
            ),
          Expanded(
            child: PageView(
              scrollDirection: widget.scrollDirection,
              physics: widget.physics,
              controller: _pageController,
              onPageChanged: (index) {
                if (!_tabController.indexIsChanging) {
                  _tabController.animateTo(index);
                }
              },
              children: widget.items.map((item) => item.screen).toList(),
            ),
          ),
          if (widget.tabsOnRight)
            Stack(
              clipBehavior: Clip.none,
              children: [
                _buildVerticalTabs(
                  theme,
                  isSmallScreen,
                  isDark: theme.brightness == Brightness.dark,
                ),
                if (_hoveredTitle != null)
                  Positioned(
                    right: 72,
                    top:
                        MediaQuery.of(context).size.height / 2 -
                        100, // Approximate center related to page or tab pos
                    child: _SectionHintOverlay(
                      text: _hoveredTitle!,
                      color: widget.indicatorColor ?? theme.primaryColor,
                      opacity: _overlayOpacity,
                      isTabsOnRight: true,
                    ),
                  ),
              ],
            ),
        ],
      );
    }

    return Column(
      children: [
        // The Top Section Bar (TabBar)
        Container(
          width: double.infinity,
          color: widget.backgroundColor ?? Colors.white,
          child: Container(
            margin: widget.margin,
            decoration: BoxDecoration(
              color: widget.cardBackgroundColor ?? Colors.grey.shade100,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(color: Colors.grey.shade300, width: 0.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: SizedBox(
              height: widget.height,
              child: TabBar(
                isScrollable: widget.isScrollable,
                tabAlignment: widget.isScrollable
                    ? TabAlignment.start
                    : TabAlignment.fill,
                dividerHeight: 0,
                controller: _tabController,
                padding: const EdgeInsets.all(2),
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(widget.borderRadius - 2),
                  color: widget.indicatorColor ?? theme.primaryColor,
                  boxShadow: [
                    BoxShadow(
                      color: (widget.indicatorColor ?? theme.primaryColor)
                          .withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: widget.selectedLabelColor ?? Colors.white,
                unselectedLabelColor:
                    widget.unselectedLabelColor ?? Colors.grey.shade600,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                  overflow: TextOverflow.ellipsis,
                ),
                tabs: widget.items.map((item) {
                  return Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(item.icon, size: isSmallScreen ? 16 : 18),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            item.title,
                            style: TextStyle(fontSize: isSmallScreen ? 11 : 12),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
        // The Tab Content (PageView replacing TabBarView)
        Expanded(
          child: PageView(
            scrollDirection: widget.scrollDirection,
            physics: widget.physics,
            controller: _pageController,
            onPageChanged: (index) {
              if (!_tabController.indexIsChanging) {
                _tabController.animateTo(index);
              }
            },
            children: widget.items.map((item) => item.screen).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalTabs(
    ThemeData theme,
    bool isSmallScreen, {
    bool isDark = false,
  }) {
    final tags = _generateTags(widget.items);
    const double itemHeight = 64.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double listHeight = constraints.maxHeight;
        // Padding to allow first/last items to be centered
        final double edgePadding = (listHeight / 2) - (itemHeight / 2);

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onPanEnd: (details) {
            final velocity = details.velocity.pixelsPerSecond.dy;
            if (velocity < -150) {
              if (_tabController.index < widget.items.length - 1) {
                animateTo(_tabController.index + 1);
              }
            } else if (velocity > 150) {
              if (_tabController.index > 0) {
                animateTo(_tabController.index - 1);
              }
            }
          },
          child: Container(
            width: 72,
            color: widget.backgroundColor ?? Colors.transparent,
            child: ListView.builder(
              controller: _tabRailController,
              itemCount: widget.items.length,
              padding: EdgeInsets.only(top: edgePadding, bottom: edgePadding),
              physics: const ClampingScrollPhysics(),
              itemBuilder: (context, index) {
                final isSelected = _tabController.index == index;
                final tag = tags[index];

                return Center(
                  child: GestureDetector(
                    onTap: () => animateTo(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOutBack,
                      width: isSelected ? 56 : 42,
                      height: isSelected ? 56 : 42,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? (widget.indicatorColor ?? theme.primaryColor)
                            : (widget.indicatorColor ?? theme.primaryColor)
                                  .withOpacity(0.1),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: isSelected
                                ? (widget.indicatorColor ?? theme.primaryColor)
                                      .withOpacity(0.4)
                                : Colors.transparent,
                            blurRadius: isSelected ? 15 : 0.01,
                            offset: isSelected
                                ? const Offset(0, 6)
                                : Offset.zero,
                            spreadRadius: isSelected ? 2 : 0,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          tag,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : (widget.indicatorColor ?? theme.primaryColor),
                            fontWeight: FontWeight.bold,
                            fontSize: isSelected ? 18 : 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

/// Triangular pointer for the hint bubble
class _ArrowPointer extends StatelessWidget {
  final double height;
  final bool isTabsOnRight;
  final Color color;
  const _ArrowPointer({
    this.height = 20,
    required this.color,
    required this.isTabsOnRight,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: height * 0.6,
      height: height,
      child: CustomPaint(painter: _ArrowPainter(color, isTabsOnRight)),
    );
  }
}

class _ArrowPainter extends CustomPainter {
  final Color color;
  final bool isTabsOnRight;
  const _ArrowPainter(this.color, this.isTabsOnRight);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = color;
    final Path path = Path();
    if (isTabsOnRight) {
      // Triangle pointing to the right (towards the tabs on right sidebar)
      path.moveTo(0, 0);
      path.lineTo(size.width, size.height / 2);
      path.lineTo(0, size.height);
    } else {
      // Triangle pointing to the left (towards tabs on left sidebar)
      path.moveTo(size.width, 0);
      path.lineTo(0, size.height / 2);
      path.lineTo(size.width, size.height);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SectionHintOverlay extends StatelessWidget {
  final String text;
  final Color color;
  final double opacity;
  final bool isTabsOnRight;

  const _SectionHintOverlay({
    required this.text,
    required this.color,
    required this.opacity,
    required this.isTabsOnRight,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: opacity,
      duration: const Duration(milliseconds: 300),
      child: IgnorePointer(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!isTabsOnRight)
              _ArrowPointer(
                height: 20,
                color: color.withOpacity(0.8),
                isTabsOnRight: isTabsOnRight,
              ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.9),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            if (isTabsOnRight)
              _ArrowPointer(
                height: 20,
                color: color.withOpacity(0.8),
                isTabsOnRight: isTabsOnRight,
              ),
          ],
        ),
      ),
    );
  }
}
