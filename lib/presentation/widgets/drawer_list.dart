import 'package:fleetgo_admin/presentation/providers/navigation_provider.dart';
import 'package:fleetgo_admin/resources/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DrawerList extends ConsumerWidget {
  const DrawerList({
    super.key,
    required this.title,
    required this.icon,
    required this.onClick,
    required this.index,
  });

  final String title, icon;
  final VoidCallback onClick;
  final int index;

  static const double itemHeight = 56;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(navigationProvider);
    final currentIndex = currentPage.index;

    return Stack(
      children: [
        AnimatedPositioned(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          left: 12,
          top:
              currentIndex * itemHeight +
              100 +
              (itemHeight - itemHeight * 0.4) / 2,
          child: Container(
            width: 3,
            height: itemHeight * 0.4,
            color: TColors.headingTexts,
          ),
        ),

        InkWell(
          highlightColor: TColors.splashTheme,
          splashColor: TColors.splashTheme,
          focusColor: TColors.splashTheme,
          onTap: onClick,
          child: Container(
            height: itemHeight,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                SizedBox(width: 12),
                Image.asset(
                  icon,
                  color:
                      currentIndex == index
                          ? TColors.darkgGey
                          : TColors.textBlack,
                  height: 20,
                  width: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle( 
                    color:
                        currentIndex == index
                            ? TColors.darkgGey
                            : TColors.textBlack,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
