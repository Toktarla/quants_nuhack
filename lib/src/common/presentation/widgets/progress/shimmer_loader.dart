import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ai_bank/src/common/utils/extensions/context_extension.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';

class ShimmerLoader extends StatelessWidget {
  const ShimmerLoader({
    this.width,
    this.height,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
    this.child,
    super.key,
  });

  final double? width;
  final double? height;
  final BorderRadius borderRadius;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final background = context.isLight
        ? AppColors.lightGrey
        : AppColors.primary;

    final shimmerChild =
        child ??
        Container(
          width: width ?? double.infinity,
          height: height ?? 16.0,
          decoration: BoxDecoration(
            color: background,
            borderRadius: borderRadius,
          ),
        );

    final greyColor1 = context.isLight
        ? Colors.grey.shade300
        : Colors.grey.shade600;
    final greyColor2 = context.isLight
        ? Colors.grey.shade100
        : Colors.grey.shade700;

    return Shimmer.fromColors(
      baseColor: greyColor1,
      highlightColor: greyColor2,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: borderRadius,
        ),
        child: shimmerChild,
      ),
    );
  }
}

class ShimmerListLoader extends StatelessWidget {
  const ShimmerListLoader({
    super.key,
    this.itemCount = 5,
    this.padding = const EdgeInsets.all(16),
    this.separator = 16,
    this.showAvatar = false,
    this.linesPerItem = 1,
    this.lineHeight = 48,
    this.avatarSize = 48,
    this.lineWidth = double.infinity,
  });

  /// How many shimmer items to display
  final int itemCount;

  /// Padding around list
  final EdgeInsets padding;

  /// Separator between items
  final double separator;

  /// Show avatar/circle on the left
  final bool showAvatar;

  /// How many lines of text to show per item
  final int linesPerItem;

  /// Height of each shimmer line (default: 14)
  final double lineHeight;

  /// Width of the first line (default: 120).
  /// Subsequent lines will be full width.
  final double lineWidth;

  /// Size of avatar (width/height, default: 48)
  final double avatarSize;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: padding,
      itemCount: itemCount,
      separatorBuilder: (_, __) => SizedBox(height: separator),
      itemBuilder: (context, index) {
        return _ShimmerCard(
          showAvatar: showAvatar,
          linesPerItem: linesPerItem,
          lineHeight: lineHeight,
          lineWidth: lineWidth,
          avatarSize: avatarSize,
        );
      },
    );
  }
}

class _ShimmerCard extends StatelessWidget {
  const _ShimmerCard({
    required this.showAvatar,
    required this.linesPerItem,
    required this.lineHeight,
    required this.lineWidth,
    required this.avatarSize,
  });

  final bool showAvatar;
  final int linesPerItem;
  final double lineHeight;
  final double lineWidth;
  final double avatarSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showAvatar) ...[
          ShimmerLoader(
            width: avatarSize,
            height: avatarSize,
            borderRadius: BorderRadius.circular(avatarSize / 2),
          ),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(linesPerItem, (i) {
              final width = (i == 0 ? lineWidth : double.infinity);

              return Padding(
                padding: EdgeInsets.only(bottom: i == linesPerItem - 1 ? 0 : 8),
                child: ShimmerLoader(width: width, height: lineHeight),
              );
            }),
          ),
        ),
      ],
    );
  }
}
