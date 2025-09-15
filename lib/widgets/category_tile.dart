import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:handpickd_home_page/gen/assets.gen.dart';
import 'package:handpickd_home_page/utils/extensions/text_style.dart';
import 'package:handpickd_home_page/utils/typography.dart';
import 'package:handpickd_home_page/widgets/home_card_clipper.dart';

class CategoryTile extends StatefulWidget {
  final String category;
  final VoidCallback onPressed;

  const CategoryTile({
    super.key,
    required this.category,
    required this.onPressed,
  });

  @override
  State<CategoryTile> createState() => _CategoryTileState();
}

class _CategoryTileState extends State<CategoryTile> {
  @override
  Widget build(BuildContext context) {
    final bgColor = switch (widget.category) {
      'Ordered earlier' => const Color(0XFF799C4D),
      'New Arrivals' => const Color(0XFFEED3AB),
      'Super Deals' => const Color(0XFFBED99B),
      'Navratri Specials' => const Color(0XFFFF8677),
      _ => const Color(0XFFEAECE9),
    };

    final textColor = switch (widget.category) {
      'Ordered earlier' => Colors.white,
      'New Arrivals' => const Color(0XFF3E3E3E),
      'Super Deals' => const Color(0XFF4D3227),
      'Navratri Specials' => Colors.white,
      _ => const Color(0XFF3A3A3A),
    };

    final AssetGenImage? image = switch (widget.category) {
      'Ordered earlier' => Assets.images.orderedEarlier,
      'New Arrivals' => Assets.images.newArrivals,
      'Super Deals' => Assets.images.superDeals,
      'Navratri Specials' => Assets.images.navratri,
      _ => null,
    };

    return GestureDetector(
      onTap: widget.onPressed,
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: ClipPath(
              clipper: HomeCardClipper(),
              child: Container(
                height: 68.h,
                width: 82.w,
                decoration: BoxDecoration(color: bgColor),
              ),
            ),
          ),
          if (image != null)
            Positioned(right: 0, top: 10, child: image.image()),
          Positioned(
            bottom: 16.h,
            left: 8.w,
            child: Text(
              widget.category.split(' ').join('\n'),
              style: kBold14.gilroy().withColor(textColor),
              textAlign: TextAlign.left,
              overflow: TextOverflow.visible,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
