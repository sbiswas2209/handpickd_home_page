import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:handpickd_home_page/gen/assets.gen.dart';
import 'package:handpickd_home_page/utils/extensions/text_style.dart';
import 'package:handpickd_home_page/utils/typography.dart';
import 'package:handpickd_home_page/widgets/home_card_clipper.dart';
import 'package:handpickd_home_page/widgets/strikethrough_painter.dart';

class HomeItem extends StatefulWidget {
  final int index;
  final String title;
  final double price;
  final String unit;
  final String imgAsset;
  final double? discount;
  final bool isFresh;
  final bool hasBeenOrdered;
  final List<String>? tags;
  final int? varieties;

  const HomeItem({
    super.key,
    required this.index,
    required this.title,
    required this.price,
    required this.unit,
    required this.imgAsset,
    this.discount,
    this.isFresh = false,
    this.hasBeenOrdered = false,
    this.tags,
    this.varieties,
  });

  @override
  State<HomeItem> createState() => _HomeItemState();
}

class _HomeItemState extends State<HomeItem> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 204.h,
      width: widget.varieties != null ? 235.w : 110.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              alignment: AlignmentGeometry.topRight,
              children: [
                // _buildCrimp(),
                _buildBg(),
                _buildPrice(),
                if (widget.discount != null) _buildDiscountRow(),
                _buildIconsColumn(),
                _buildVarieties(),
                _buildTags(),
                _buildImage(),
                if (widget.hasBeenOrdered) ...[
                  _buildOrderedCheck(),
                  _buildComingTomorrow(),
                ],
                if (widget.varieties == null) ...[
                  Positioned(
                    bottom: 20.h,
                    left: 0,
                    child: Text(widget.title, style: kMedium12.gilroy()),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrice() {
    Widget buildPriceText() {
      return Text(
        '₹${widget.price.toStringAsFixed(0)}',
        style: kRegular12.gilroy(),
      );
    }

    return Positioned(
      top: 8.h,
      left: 6.w,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          widget.discount != null
              ? CustomPaint(
                  painter: StrikethroughPainter(
                    text: widget.price.toStringAsFixed(0),
                    textStyle: kRegular10.gilroy(),
                    angleInDegrees: -10,
                  ),
                  child: buildPriceText(),
                )
              : buildPriceText(),
          Text('/${widget.unit}', style: kRegular10.gilroy()),
        ],
      ),
    );
  }

  Widget _buildDiscountRow() {
    return Positioned(
      top: 23.h,
      left: 6.w,
      child: Transform.rotate(
        angle: -pi / 12,
        child: Text("${widget.discount}/-", style: kBold14.kalam()),
      ),
    );
  }

  Widget _buildIconsColumn() {
    if (widget.hasBeenOrdered) {
      return const SizedBox.shrink();
    }
    final isExpanded = widget.varieties != null;
    return Positioned(
      top: 8.h,
      right: isExpanded ? 25.w : 5.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (widget.discount != null)
            Padding(
              padding: EdgeInsets.only(bottom: 10.h),
              child: SvgPicture.asset(Assets.icons.percent, height: 12.sp),
            ),
          if (widget.isFresh)
            SvgPicture.asset(Assets.icons.leaf, height: 12.sp),
        ],
      ),
    );
  }

  Widget _buildImage() {
    final isExpanded = widget.varieties != null;
    return Positioned(
      bottom: isExpanded ? 65.h : 55.h,
      right: isExpanded ? 18.w : 8.w,
      child: Image.asset(
        widget.imgAsset,
        width: 90.w,
        height: 90.h,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildTags() {
    if ((widget.tags ?? []).isEmpty) {
      return const SizedBox.shrink();
    }
    final tag = widget.tags!.first.toUpperCase();
    final bgColor = switch (tag) {
      'JUST ARRIVED' => const Color(0XFFEED3AB),
      'NAVRATRI SPECIAL' => const Color(0XFFFF8677),
      'SUPER DEALS' => const Color(0XFFBED99B),
      _ => const Color(0XFFD3D3D3),
    };

    final textColor = switch (tag) {
      'JUST ARRIVED' => const Color(0XFF835203),
      'NAVRATRI SPECIAL' => const Color(0XFFFFFFFF),
      'SUPER DEALS' => const Color(0XFF164223),
      _ => const Color(0XFF3E3E3E),
    };
    return Positioned(
      left: 0,
      top: 50.h,
      child: Container(
        color: bgColor,
        padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 3.w),
        child: Text(
          widget.tags!.first,
          style: kSemiBold8.gilroy().withColor(textColor),
        ),
      ),
    );
  }

  Widget _buildVarieties() {
    final isExpanded = widget.varieties != null;
    if (!isExpanded) {
      return const SizedBox.shrink();
    }
    return Positioned(
      bottom: 71.h,
      left: 8.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title, style: kMedium14.gilroy()),
          RichText(
            text: TextSpan(
              text: '${widget.varieties ?? 1}\n',
              style: kBold32.gilroy().copyWith(height: 1),
              children: [
                TextSpan(text: 'varieties', style: kRegular12.gilroy()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCrimp() {
    if (widget.index != 0) {
      return const SizedBox.shrink();
    }
    return Positioned(
      bottom: 0,
      right: 0,
      child: SvgPicture.asset(Assets.images.crimp),
    );
  }

  Widget _buildComingTomorrow() {
    return Positioned(
      bottom: 100.h,
      left: 0,
      right: 0,
      child: Transform.rotate(
        angle: -pi / 12,
        child: Container(
          color: Colors.white,
          child: Text(
            'Coming tomorrow',
            style: kRegular10.kalam().withColor(Color(0XFF518216)),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildOrderedCheck() {
    return Positioned(
      top: 0,
      right: 0,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0XFF799C4D),
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(4),
        child: Icon(Icons.check, color: Colors.white, size: 12.sp),
      ),
    );
  }

  Widget _buildBg() {
    final isExpanded = widget.varieties != null;
    final width = widget.varieties != null ? (1.sw * 2) / 3 : 1.sw / 3;
    final height = widget.varieties != null ? 170.h : 150.h;

    Widget buildContainer([Color bgColor = Colors.white]) {
      return ClipPath(
        clipper: HomeCardClipper(),
        child: Container(
          width: width - (isExpanded ? 40.w : 0),
          height: height - (isExpanded ? 30.h : 0),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(15),
                blurRadius: 4.r,
                offset: Offset(0, 2.h),
              ),
            ],
          ),
        ),
      );
    }

    if (widget.varieties != null) {
      return SizedBox(
        height: height,
        width: width,
        child: Stack(
          children: [
            Positioned(
              top: 8,
              left: 12,
              child: Transform.rotate(angle: pi / 50, child: buildContainer()),
            ),
            Positioned(
              top: 3,
              left: 6,
              child: Transform.rotate(
                angle: pi / 50,
                child: buildContainer(Color(0XFFC7CEC5)),
              ),
            ),
            Positioned(top: 0, left: 0, child: buildContainer()),
          ],
        ),
      );
    } else {
      return buildContainer();
    }
  }
}
