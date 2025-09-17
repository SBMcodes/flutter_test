import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';

class _MyHeader {
  final String title;
  final bool visible;

  _MyHeader({required this.title, required this.visible});
}

final _cardHeaderSize = 250.0;

class ListByMonth extends StatefulWidget {
  const ListByMonth({super.key});

  @override
  State<ListByMonth> createState() => _ListByMonthState();
}

class _ListByMonthState extends State<ListByMonth> {
  final headerNotifier = ValueNotifier<_MyHeader?>(null);
  final scrollNotifier = ValueNotifier(0.0);

  final scrollController = ScrollController();

  void _refreshHeader(String title, bool visible, {String? lastOne}) {
    final headerValue = headerNotifier.value;
    final headerTitle = headerValue?.title ?? title;
    final headerVisible = headerValue?.visible ?? false;

    if (scrollController.offset > 0 &&
        (headerTitle != title || lastOne != null || headerVisible != visible)) {
      Future.microtask(() {
        if (!visible && lastOne != null) {
          headerNotifier.value = _MyHeader(title: lastOne, visible: true);
        } else {
          headerNotifier.value = _MyHeader(title: title, visible: visible);
        }
      });
    }
  }

  void _onScroll() {
    scrollNotifier.value = scrollController.offset;
  }

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    scrollController.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData.dark(),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Stack(
            children: [
              CustomScrollView(
                controller: scrollController,
                physics: BouncingScrollPhysics(),
                slivers: [
                  ValueListenableBuilder(
                    valueListenable: scrollNotifier,
                    builder: (context, snapshot, child) {
                      final space = _cardHeaderSize - kToolbarHeight;
                      final percent = lerpDouble(
                        0.0,
                        -pi / 2,
                        (snapshot / space).clamp(0.0, 1.0),
                      )!;
                      final opacity = lerpDouble(
                        1.0,
                        0.0,
                        (snapshot / space).clamp(0.0, 1.0),
                      )!;

                      return SliverAppBar(
                        automaticallyImplyLeading: false,
                        centerTitle: false,
                        leading: null,
                        backgroundColor: Colors.transparent,
                        expandedHeight: _cardHeaderSize,
                        title: Text(
                          "\$45.68",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        stretch: true,
                        flexibleSpace: FlexibleSpaceBar(
                          stretchModes: [StretchMode.blurBackground],
                          background: Padding(
                            padding: const EdgeInsets.only(top: kToolbarHeight),
                            child: Center(
                              child: Opacity(
                                opacity: opacity,
                                child: Transform(
                                  transform: Matrix4.identity()
                                    ..setEntry(3, 2, 0.003)
                                    ..rotateX(percent),
                                  alignment: Alignment.center,
                                  child: ListView(
                                    scrollDirection: Axis.horizontal,
                                    padding: const EdgeInsets.only(
                                      top: 20.0,
                                      left: 20.0,
                                    ),
                                    children: [
                                      Container(
                                        color: Colors.primaries[0],
                                        width: 150,
                                      ),
                                      const SizedBox(width: 10),
                                      Container(
                                        color: Colors.primaries[1],
                                        width: 150,
                                      ),
                                      const SizedBox(width: 10),
                                      Container(
                                        color: Colors.primaries[2],
                                        width: 150,
                                      ),
                                      const SizedBox(width: 10),
                                      Container(
                                        color: Colors.primaries[3],
                                        width: 150,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  ...[
                    SliverPersistentHeader(
                      delegate: _HeaderTitle(
                        onHeaderChanged: (visible) {
                          _refreshHeader('April', visible);
                        },
                        title: "Latest Transactions",
                      ),
                    ),
                    SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        return ListTile(title: Text("Title: ${index + 1}"));
                      }, childCount: 15),
                    ),
                  ],

                  ...[
                    SliverPersistentHeader(
                      delegate: _HeaderTitle(
                        onHeaderChanged: (visible) {
                          _refreshHeader('March', visible, lastOne: "April");
                        },
                        title: "March 18",
                      ),
                    ),
                    SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        return ListTile(title: Text("Title: ${index + 1}"));
                      }, childCount: 20),
                    ),
                  ],
                ],
              ),

              // Animated Header
              ValueListenableBuilder<_MyHeader?>(
                valueListenable: headerNotifier,
                builder: (context, snapshot, child) {
                  final visible = snapshot?.visible ?? false;
                  final title = snapshot?.title ?? "";
                  return Positioned(
                    left: 15,
                    right: 0,
                    top: 0,
                    child: AnimatedSwitcher(
                      duration: Duration(milliseconds: 300),
                      transitionBuilder: (widget, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SizeTransition(
                            sizeFactor: animation,
                            child: widget,
                          ),
                        );
                      },
                      child: visible
                          ? DecoratedBox(
                              key: Key(title),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.7),
                              ),
                              child: Text(
                                title,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            )
                          : SizedBox.shrink(),
                    ),
                  );
                },
              ),

              Positioned(
                right: 10,
                top: 0,
                child: CircleAvatar(
                  backgroundColor: Colors.black,
                  child: Icon(Icons.compare_arrows_sharp),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

const _maxHeaderTitleHeight = 55.0;
typedef OnHeaderChanged = void Function(bool visible);

class _HeaderTitle extends SliverPersistentHeaderDelegate {
  final OnHeaderChanged _onHeaderChanged;
  final String title;

  _HeaderTitle({required OnHeaderChanged onHeaderChanged, required this.title})
    : _onHeaderChanged = onHeaderChanged;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    if (shrinkOffset > 0) {
      _onHeaderChanged(true);
    } else {
      _onHeaderChanged(false);
    }

    return Padding(
      padding: EdgeInsetsGeometry.only(left: 15.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
        ),
      ),
    );
  }

  @override
  double get maxExtent => _maxHeaderTitleHeight;

  @override
  double get minExtent => _maxHeaderTitleHeight;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
