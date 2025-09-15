import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:handpickd_home_page/domain/cubits/home_cubit.dart';
import 'package:handpickd_home_page/domain/states/home_state.dart';
import 'package:handpickd_home_page/gen/assets.gen.dart';
import 'package:handpickd_home_page/utils/extensions/text_style.dart';
import 'package:handpickd_home_page/utils/typography.dart';
import 'package:handpickd_home_page/widgets/category_tile.dart';
import 'package:handpickd_home_page/widgets/frosted_container.dart';
import 'package:handpickd_home_page/widgets/home_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<bool> _isScrolled = ValueNotifier(false);

  final categories = [
    "Ordered earlier",
    "New Arrivals",
    "Super Deals",
    "Navratri Specials",
  ];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeCubit>().fetchProducts().catchError((e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      });
      if (mounted) {
        _scrollController.addListener(() {
          if (_scrollController.offset > 0) {
            _isScrolled.value = true;
          } else {
            _isScrolled.value = false;
          }
        });
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          ValueListenableBuilder(
            valueListenable: _isScrolled,
            builder: (context, isScrolled, child) {
              return SliverAppBar(
                collapsedHeight: kToolbarHeight,
                expandedHeight: 160.h,
                floating: true,
                flexibleSpace: Container(
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(16.r),
                    ),
                  ),
                  child: Assets.images.appBarBackground.image(
                    fit: BoxFit.fitWidth,
                    opacity: const AlwaysStoppedAnimation(0.16),
                  ),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(16.r),
                  ),
                ),
                leading: Padding(
                  padding: EdgeInsets.only(left: 16.w),
                  child: Container(
                    width: 36.sp,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(10),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Assets.images.person.image(),
                  ),
                ),
                title: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Hi, Parinda Ji", style: kRegular24),
                    Text(
                      "What would you like to get tomorrow.",
                      style: kRegular12.gilroy(),
                    ),
                  ],
                ),
                centerTitle: false,
                actions: [
                  Container(
                    width: 36.sp,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(10),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(6.sp),
                      child: SvgPicture.asset(Assets.images.bell),
                    ),
                  ),
                  Container(
                    width: 36.sp,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(10),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(6.sp),
                      child: SvgPicture.asset(Assets.images.wallet),
                    ),
                  ),
                ],
                bottom: PreferredSize(
                  preferredSize: Size.fromHeight(100.h),
                  child: LimitedBox(
                    maxHeight: 100.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w)
                              .copyWith(
                                left: index == 0 ? 16.w : 8.w,
                                right: index == categories.length - 1
                                    ? 16.w
                                    : 8.w,
                              ),
                          child: Tooltip(
                            message: "No orders yet",
                            textStyle: kRegular12.kalam().withColor(
                              const Color(0XFFB2B2B2),
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha(10),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            preferBelow: true,
                            child: CategoryTile(
                              category: categories[index],
                              onPressed: () {
                                context.read<HomeCubit>().filterItems(
                                  categories[index],
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
          SliverToBoxAdapter(
            child: BlocBuilder<HomeCubit, HomeState>(
              bloc: context.read<HomeCubit>(),
              builder: (context, state) {
                if (state is ProductsLoaded) {
                  return Padding(
                    padding: EdgeInsets.only(top: 50.h),
                    child: Wrap(
                      spacing: 8,
                      alignment: WrapAlignment.center,
                      children: state.products
                          .asMap()
                          .map((index, p) {
                            return MapEntry(
                              index,
                              HomeItem(
                                index: index,
                                title: p.name,
                                price: p.price,
                                unit: p.unit,
                                imgAsset: p.imgAsset,
                                varieties: p.varieties,
                                discount: p.discount,
                                isFresh: p.isFresh,
                                tags: p.tags,
                                hasBeenOrdered: p.hasBeenOrdered,
                              ),
                            );
                          })
                          .values
                          .toList(),
                    ),
                  );
                } else if (state is HomeLoading) {
                  return Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        const Color(0XFFBB8C46),
                      ),
                    ),
                  );
                } else {
                  return Center(
                    child: Text(
                      "Failed to load products",
                      style: kBold14.gilroy(),
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
      floatingActionButton: SizedBox(
        width: double.maxFinite,
        child: Padding(
          padding: EdgeInsets.only(left: 32.w, right: 8.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FrostedContainer(
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
                height: 56.sp,
                width: 56.sp,
                child: Padding(
                  padding: EdgeInsets.all(16.sp),
                  child: SvgPicture.asset(Assets.icons.cart),
                ),
              ),
              FrostedContainer(
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
                height: 56.sp,
                width: 56.sp,
                child: Padding(
                  padding: EdgeInsets.all(16.sp),
                  child: SvgPicture.asset(Assets.icons.home, height: 20.h),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
