import 'package:flutter/material.dart';
import 'package:test_2/dataclasses/album.dart';

import 'package:vector_math/vector_math_64.dart' as vector;

class AnimatedScroll extends StatefulWidget {
  const AnimatedScroll({super.key});

  @override
  State<AnimatedScroll> createState() => _AnimatedScrollState();
}

class _AnimatedScrollState extends State<AnimatedScroll> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverPersistentHeader(pinned: true, delegate: _VinylDiscHeader()),
            SliverToBoxAdapter(
              child: Container(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  currentAlbum.description,
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const _maxHeaderExtent = 350.0;
const _minHeaderExtent = 100.0;

const _maxImageSize = 160.0;
const _minImageSize = 60.0;

const _discLeftMargin = 150.0;

const _maxTitleSize = 36.0;
const _maxSubTitleSize = 18.0;

const _minTitleSize = 18.0;
const _minSubTitleSize = 16.0;

class _VinylDiscHeader extends SliverPersistentHeaderDelegate {
  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final shrinkPercent = shrinkOffset / _maxHeaderExtent;
    final size = MediaQuery.of(context).size;

    final currentImageSize = (_maxImageSize * (1 - shrinkPercent)).clamp(
      _minImageSize,
      _maxImageSize,
    );

    final minLeftTextMargin = size.width / 4;
    final leftTextMargin = minLeftTextMargin + (50.0 * shrinkPercent);

    return Container(
      color: const Color.fromARGB(255, 230, 230, 230),
      child: Stack(
        children: [
          Positioned(
            top: 36,
            left: leftTextMargin,
            height: _maxImageSize,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentAlbum.artist,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: (_maxTitleSize * (1 - shrinkPercent)).clamp(
                      _minTitleSize,
                      _maxTitleSize,
                    ),
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  currentAlbum.album,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: (_maxSubTitleSize * (1 - shrinkPercent)).clamp(
                      _minSubTitleSize,
                      _maxSubTitleSize,
                    ),
                    letterSpacing: -0.5,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 20,
            left: (_discLeftMargin * (1 - shrinkPercent)).clamp(
              35,
              _discLeftMargin,
            ),
            height: currentImageSize,
            child: Transform.rotate(
              angle: vector.radians(360 * shrinkPercent),
              child: Image.asset(currentAlbum.imageDisc),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 35,
            height: currentImageSize,
            child: Image.asset(currentAlbum.imageAlbum),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => _maxHeaderExtent;

  @override
  double get minExtent => _minHeaderExtent;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
