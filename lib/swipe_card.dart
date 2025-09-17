import 'dart:ui';

import 'package:flutter/material.dart';

// https://www.youtube.com/watch?v=YeV2ZYn2_JI

class SwipeCard extends StatefulWidget {
  const SwipeCard({super.key});

  @override
  State<SwipeCard> createState() => _SwipeCardState();
}

class _SwipeCardState extends State<SwipeCard> {
  double itemExtent = 0;
  final int viszItems = 8, initialIdx = 7;
  final EdgeInsetsGeometry _padding = EdgeInsets.all(10);
  // final ValueChanged<int> onTapFrontItem, onChangeItem;
  final Color backItemsShadowColor = Colors.black;

  late PageController _pageController;
  int _curIdx = 0;
  double _pagePercent = 0;

  late List<Widget> swipeItems = List.generate(viszItems, (idx) {
    return Container(
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          width: 10,
          color: Colors.primaries[idx % (Colors.primaries.length)],
        ),
      ),
      child: Text("Text"),
    );
  });

  @override
  void initState() {
    super.initState();

    _pageController = PageController(
      initialPage: initialIdx,
      viewportFraction: 1 / viszItems,
    );

    _pageController.addListener(_pageListener);
  }

  @override
  void dispose() {
    _pageController.removeListener(_pageListener);
    _pageController.dispose();
    super.dispose();
  }

  void _pageListener() {
    _curIdx = _pageController.page!.floor();
    _pagePercent = (_pageController.page! - _curIdx).abs();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    itemExtent = MediaQuery.of(context).size.height * 0.33;
    return SafeArea(
      child: Scaffold(
        // Perspective List View
        // children,itemExtent,viszItems,initialIdx,padding,onTapFrontItem,onChangeItem,backItemShadowColor
        body: Stack(
          children: [
            Padding(
              padding: _padding,
              child: swipe_card_perspective_item(
                currentIdx: _curIdx,
                generateItems: viszItems,
                heightItem: itemExtent,
                pagePercent: _pagePercent,
                children: swipeItems,
              ),
            ),

            // Void Page View
            PageView.builder(
              scrollDirection: Axis.vertical,
              controller: _pageController,
              physics: BouncingScrollPhysics(),
              onPageChanged: (value) {
                // if(_onChangeItem!=null){
                //   _onChangeItem(value);
                // }
              },
              itemCount: viszItems,
              itemBuilder: (context, index) {
                return SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class swipe_card_perspective_item extends StatelessWidget {
  const swipe_card_perspective_item({
    super.key,
    required this.generateItems,
    required this.currentIdx,
    required this.heightItem,
    required this.pagePercent,
    required this.children,
  });

  final int generateItems, currentIdx;
  final double heightItem, pagePercent;

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        return Stack(
          fit: StackFit.expand,
          children: List.generate(generateItems, (idx) {
            final invertedIdx = (generateItems - 2) - idx;
            final idxPlus = idx + 1;
            final posPerc = idxPlus / generateItems;
            final endPosPerc = idx / generateItems;

            return (currentIdx > invertedIdx)
                ? TransformedSwipeItem(
                    heightItem: heightItem,
                    factorChange: pagePercent,
                    scale: lerpDouble(0.5, 1.0, posPerc)!.toDouble(),
                    endScale: lerpDouble(0.5, 1.0, endPosPerc)!.toDouble(),
                    translateY: (height - heightItem) * posPerc,
                    endTranslateY: (height - heightItem) * endPosPerc,
                    child: children[currentIdx - (invertedIdx + 1)],
                  )
                : SizedBox();
          }),
        );
      },
    );
  }
}

class TransformedSwipeItem extends StatelessWidget {
  const TransformedSwipeItem({
    super.key,
    required this.child,
    required this.heightItem,
    required this.factorChange,
    this.scale = 1,
    this.endScale = 1,
    this.translateY = 0,
    this.endTranslateY = 0,
  });

  final Widget child;
  final double heightItem,
      scale,
      endScale,
      translateY,
      endTranslateY,
      factorChange;

  @override
  Widget build(BuildContext context) {
    return Transform(
      alignment: Alignment.topCenter,
      transform: Matrix4.identity()
        ..scale(lerpDouble(scale, endScale, factorChange))
        ..translate(
          0.0,
          lerpDouble(translateY, endTranslateY, factorChange)!,
          0.0,
        ),
      child: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          height: heightItem,
          width: double.infinity,
          child: child,
        ),
      ),
    );
  }
}
