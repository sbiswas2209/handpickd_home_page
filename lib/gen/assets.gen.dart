/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class $AssetsDataGen {
  const $AssetsDataGen();

  /// File path: assets/data/data.json
  String get data => 'assets/data/data.json';

  /// List of all assets
  List<String> get values => [data];
}

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/cart.svg
  String get cart => 'assets/icons/cart.svg';

  /// File path: assets/icons/home.svg
  String get home => 'assets/icons/home.svg';

  /// File path: assets/icons/leaf.svg
  String get leaf => 'assets/icons/leaf.svg';

  /// File path: assets/icons/percent.svg
  String get percent => 'assets/icons/percent.svg';

  /// List of all assets
  List<String> get values => [cart, home, leaf, percent];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/app_bar_background.png
  AssetGenImage get appBarBackground =>
      const AssetGenImage('assets/images/app_bar_background.png');

  /// File path: assets/images/bell.svg
  String get bell => 'assets/images/bell.svg';

  /// File path: assets/images/crimp.svg
  String get crimp => 'assets/images/crimp.svg';

  /// File path: assets/images/navratri.png
  AssetGenImage get navratri =>
      const AssetGenImage('assets/images/navratri.png');

  /// File path: assets/images/new_arrivals.png
  AssetGenImage get newArrivals =>
      const AssetGenImage('assets/images/new_arrivals.png');

  /// File path: assets/images/ordered_earlier.png
  AssetGenImage get orderedEarlier =>
      const AssetGenImage('assets/images/ordered_earlier.png');

  /// File path: assets/images/person.png
  AssetGenImage get person => const AssetGenImage('assets/images/person.png');

  /// File path: assets/images/super_deals.png
  AssetGenImage get superDeals =>
      const AssetGenImage('assets/images/super_deals.png');

  /// File path: assets/images/wallet.svg
  String get wallet => 'assets/images/wallet.svg';

  /// List of all assets
  List<dynamic> get values => [
    appBarBackground,
    bell,
    crimp,
    navratri,
    newArrivals,
    orderedEarlier,
    person,
    superDeals,
    wallet,
  ];
}

class $AssetsRemoteGen {
  const $AssetsRemoteGen();

  /// File path: assets/remote/banana.png
  AssetGenImage get banana => const AssetGenImage('assets/remote/banana.png');

  /// File path: assets/remote/beetroot.png
  AssetGenImage get beetroot =>
      const AssetGenImage('assets/remote/beetroot.png');

  /// File path: assets/remote/mango.png
  AssetGenImage get mango => const AssetGenImage('assets/remote/mango.png');

  /// File path: assets/remote/tomato.png
  AssetGenImage get tomato => const AssetGenImage('assets/remote/tomato.png');

  /// List of all assets
  List<AssetGenImage> get values => [banana, beetroot, mango, tomato];
}

class $AssetsVectorGen {
  const $AssetsVectorGen();

  /// File path: assets/vector/collapsed_bg_alpha.svg
  String get collapsedBgAlpha => 'assets/vector/collapsed_bg_alpha.svg';

  /// File path: assets/vector/collapsed_bg_beta.svg
  String get collapsedBgBeta => 'assets/vector/collapsed_bg_beta.svg';

  /// File path: assets/vector/expanded_bg_alpha.svg
  String get expandedBgAlpha => 'assets/vector/expanded_bg_alpha.svg';

  /// List of all assets
  List<String> get values => [
    collapsedBgAlpha,
    collapsedBgBeta,
    expandedBgAlpha,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsDataGen data = $AssetsDataGen();
  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsRemoteGen remote = $AssetsRemoteGen();
  static const $AssetsVectorGen vector = $AssetsVectorGen();
}

class AssetGenImage {
  const AssetGenImage(this._assetName, {this.size, this.flavors = const {}});

  final String _assetName;

  final Size? size;
  final Set<String> flavors;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
