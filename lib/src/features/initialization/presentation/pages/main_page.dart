import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ai_bank/src/common/utils/extensions/context_extension.dart';
import 'package:ai_bank/src/config/gen/assets.gen.dart';
import 'package:ai_bank/src/config/styles/app_colors.dart';

class MainPage extends StatefulWidget {
  const MainPage({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: _buildNavIcon(
              isActive: widget.navigationShell.currentIndex == 0,
              asset: Assets.icons.home.path,
            ),
            label: context.localization.home,
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(
              isActive: widget.navigationShell.currentIndex == 1,
              asset: Assets.icons.location.path,
            ),
            label: context.localization.map,
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(
              isActive: widget.navigationShell.currentIndex == 2,
              asset: Assets.icons.favourite.path,
            ),
            label: context.localization.favorites,
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(
              isActive: widget.navigationShell.currentIndex == 3,
              asset: Assets.icons.profile.path,
            ),
            label: context.localization.profile,
          ),
        ],
        currentIndex: widget.navigationShell.currentIndex,
        onTap: (index) {
          widget.navigationShell.goBranch(index);
        },
      ),
    );
  }

  Widget _buildNavIcon({required bool isActive, required String asset}) {
    return SvgPicture.asset(
      asset,
      colorFilter: ColorFilter.mode(
        isActive ? AppColors.primary : AppColors.white,
        BlendMode.srcIn,
      ),
    );
  }
}
