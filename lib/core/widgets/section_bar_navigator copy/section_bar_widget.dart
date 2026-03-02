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
  int _lastIndex = -1;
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
      } else if (item.title.length >= 2) {
        tag = item.title.substring(0, 2).toUpperCase();
      }

      // Basic uniqueness check
      if (seen.contains(tag) && item.title.length >= 2) {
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
    _tabRailController = ScrollController();
    if (widget.controller == null) {
      _internalController = TabController(
        length: widget.items.length,
        vsync: this,
        initialIndex: widget.initialIndex,
      );
    }
    _lastIndex = _tabController.index;
    _tabController.addListener(_handleTabChange);

    // Initial centering of the active circular tab
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _centerTab(_tabController.index, animate: false);
    });
  }

  void _handleTabChange() {
    if (_tabController.index != _lastIndex) {
      _lastIndex = _tabController.index;
      _centerTab(_lastIndex);
      widget.onTabChanged?.call(_lastIndex);
      HapticFeedback.lightImpact();
    }
    if (mounted) setState(() {});
  }

  void _centerTab(int index, {bool animate = true}) {
    final controller = _tabRailController;
    if (controller == null || !controller.hasClients) return;

    const double itemHeight = 72.0; // Circular item (56) + margin (16)
    final double targetOffset = (index * itemHeight);

    if (animate) {
      controller.animateTo(
        targetOffset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    } else {
      controller.jumpTo(targetOffset);
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChange);
    _internalController?.dispose();
    _tabRailController?.dispose();
    super.dispose();
  }

  /// Public method to animate to a specific tab
  void animateTo(int index) {
    _tabController.animateTo(index);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSmallScreen = MediaQuery.of(context).size.width < 400;

    if (widget.isVertical) {
      return Row(
        children: [
          if (!widget.tabsOnRight)
            _buildVerticalTabs(
              theme,
              isSmallScreen,
              isDark: theme.brightness == Brightness.dark,
            ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: widget.physics,
              children: widget.items.map((item) => item.screen).toList(),
            ),
          ),
          if (widget.tabsOnRight)
            _buildVerticalTabs(
              theme,
              isSmallScreen,
              isDark: theme.brightness == Brightness.dark,
            ),
        ],
      );
    }

    // Horizontal logic
    final tags = _generateTags(widget.items);
    return Column(
      children: [
        Container(
          width: double.infinity,
          color: widget.backgroundColor ?? Colors.white,
          child: Container(
            margin: widget.margin,
            decoration: BoxDecoration(
              color: widget.cardBackgroundColor ?? Colors.grey.shade100,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(color: Colors.grey.shade300, width: 0.5),
            ),
            child: SizedBox(
              height: widget.height + 10,
              child: TabBar(
                isScrollable: widget.isScrollable,
                tabAlignment: widget.isScrollable
                    ? TabAlignment.start
                    : TabAlignment.center,
                dividerHeight: 0,
                controller: _tabController,
                padding: const EdgeInsets.all(4),
                indicator: BoxDecoration(
                  shape: BoxShape.circle,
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
                tabs: List.generate(widget.items.length, (i) {
                  return Tab(
                    child: Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      child: Text(
                        tags[i],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            physics: widget.physics,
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

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onVerticalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0;
        if (velocity < -300) {
          if (_tabController.index < widget.items.length - 1) {
            animateTo(_tabController.index + 1);
          }
        } else if (velocity > 300) {
          if (_tabController.index > 0) {
            animateTo(_tabController.index - 1);
          }
        }
      },
      child: Container(
        width: 80,
        color: widget.backgroundColor ?? Colors.transparent,
        child: LayoutBuilder(
          builder: (context, constraints) {
            const double itemHeight = 72.0; // Circle (56) + margin (16)
            final double edgePadding =
                (constraints.maxHeight / 2) - (itemHeight / 2);

            return ListView.builder(
              controller: _tabRailController,
              itemCount: widget.items.length,
              padding: EdgeInsets.only(top: edgePadding, bottom: edgePadding),
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final isSelected = _tabController.index == index;
                final tag = tags[index];

                return Center(
                  child: GestureDetector(
                    onTap: () => animateTo(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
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
                            blurRadius: isSelected ? 12 : 0,
                            offset: isSelected
                                ? const Offset(0, 4)
                                : Offset.zero,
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
            );
          },
        ),
      ),
    );
  }
}
