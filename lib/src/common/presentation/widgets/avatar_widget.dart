import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:ai_bank/bootstrap.dart';
import 'package:ai_bank/src/common/presentation/widgets/progress/shimmer_loader.dart';
import 'package:ai_bank/src/common/utils/utils.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';

class AvatarWidget extends StatelessWidget {
  const AvatarWidget({
    required this.avatarUrl,
    this.width = 60,
    this.height = 60,
    this.fit = BoxFit.cover,
    this.fallbackIcon,
    super.key,
  });

  final String? avatarUrl;
  final double width;
  final double height;
  final BoxFit fit;
  final Widget? fallbackIcon;

  @override
  Widget build(BuildContext context) {
    if (avatarUrl == null || avatarUrl!.isEmpty) {
      talker.warning('Avatar: URL is null or empty');
      return _buildFallbackIcon();
    }

    talker.info('Avatar URL: $avatarUrl');

    if (AppUtils.isNetworkUrl(avatarUrl)) {
      talker.info('Avatar: Loading from network');
      return _buildNetworkImage();
    } else {
      talker.info('Avatar: Loading from local file');
      return _buildLocalImage();
    }
  }

  Widget _buildNetworkImage() {
    return CachedNetworkImage(
      imageUrl: avatarUrl!,
      width: width,
      height: height,
      fit: fit,
      placeholder: (_, __) => ShimmerLoader(height: height, width: width),
      errorWidget: (_, __, ___) => _buildFallbackIcon(),
    );
  }

  Widget _buildLocalImage() {
    final file = File(avatarUrl!);

    if (!file.existsSync()) {
      talker.error('Avatar: Local file does not exist at path: $avatarUrl');
      return _buildFallbackIcon();
    }

    talker.info('Avatar: Local file exists, displaying image');
    return Image.file(
      file,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        talker.error('Avatar: Error loading local file: $error');
        return _buildFallbackIcon();
      },
    );
  }

  Widget _buildFallbackIcon() {
    return fallbackIcon ??
        Icon(Icons.person, color: AppColors.white, size: width * 0.5);
  }
}
