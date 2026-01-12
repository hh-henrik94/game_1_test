// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsAudioGen {
  const $AssetsAudioGen();

  /// File path: assets/audio/bg.wav
  String get bg => 'assets/audio/bg.wav';

  /// File path: assets/audio/click.wav
  String get click => 'assets/audio/click.wav';

  /// File path: assets/audio/game.wav
  String get game => 'assets/audio/game.wav';

  /// File path: assets/audio/slot.wav
  String get slot => 'assets/audio/slot.wav';

  /// File path: assets/audio/win.mp3
  String get win => 'assets/audio/win.mp3';

  /// List of all assets
  List<String> get values => [bg, click, game, slot, win];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// Directory path: assets/images/onboarding
  $AssetsImagesOnboardingGen get onboarding =>
      const $AssetsImagesOnboardingGen();
}

class $AssetsImagesOnboardingGen {
  const $AssetsImagesOnboardingGen();

  /// File path: assets/images/onboarding/beautyy.png
  AssetGenImage get beautyy =>
      const AssetGenImage('assets/images/onboarding/beautyy.png');

  /// File path: assets/images/onboarding/onb1_title.png
  AssetGenImage get onb1Title =>
      const AssetGenImage('assets/images/onboarding/onb1_title.png');

  /// File path: assets/images/onboarding/onb2_title.png
  AssetGenImage get onb2Title =>
      const AssetGenImage('assets/images/onboarding/onb2_title.png');

  /// File path: assets/images/onboarding/onb3_title.png
  AssetGenImage get onb3Title =>
      const AssetGenImage('assets/images/onboarding/onb3_title.png');

  /// File path: assets/images/onboarding/onb4_title.png
  AssetGenImage get onb4Title =>
      const AssetGenImage('assets/images/onboarding/onb4_title.png');

  /// File path: assets/images/onboarding/onb_1.png
  AssetGenImage get onb1 =>
      const AssetGenImage('assets/images/onboarding/onb_1.png');

  /// File path: assets/images/onboarding/onb_1_back.png
  AssetGenImage get onb1Back =>
      const AssetGenImage('assets/images/onboarding/onb_1_back.png');

  /// File path: assets/images/onboarding/onb_2.png
  AssetGenImage get onb2 =>
      const AssetGenImage('assets/images/onboarding/onb_2.png');

  /// File path: assets/images/onboarding/onb_2_back.png
  AssetGenImage get onb2Back =>
      const AssetGenImage('assets/images/onboarding/onb_2_back.png');

  /// File path: assets/images/onboarding/onb_3.png
  AssetGenImage get onb3 =>
      const AssetGenImage('assets/images/onboarding/onb_3.png');

  /// File path: assets/images/onboarding/onb_3_back.png
  AssetGenImage get onb3Back =>
      const AssetGenImage('assets/images/onboarding/onb_3_back.png');

  /// File path: assets/images/onboarding/onb_4.png
  AssetGenImage get onb4 =>
      const AssetGenImage('assets/images/onboarding/onb_4.png');

  /// File path: assets/images/onboarding/onb_4_back.png
  AssetGenImage get onb4Back =>
      const AssetGenImage('assets/images/onboarding/onb_4_back.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    beautyy,
    onb1Title,
    onb2Title,
    onb3Title,
    onb4Title,
    onb1,
    onb1Back,
    onb2,
    onb2Back,
    onb3,
    onb3Back,
    onb4,
    onb4Back,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsAudioGen audio = $AssetsAudioGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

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

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
