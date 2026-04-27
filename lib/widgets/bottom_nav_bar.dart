import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../Utils/app_colors.dart';
import '../Utils/app_fontsize.dart';
import '../blocs/stocks/nav_bloc.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavBloc, NavState>(
      builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border(top: BorderSide(color: AppColors.grey.shade200)),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0, right: 8.0),
              child: SizedBox(
                height: 56,
                child: Row(
                  children: [
                    _NavItem(
                      icon: Icons.bookmark_border,
                      label: 'Watchlist',
                      index: 0,
                      selected: state.selectedIndex == 0,
                    ),
                    _NavItem(
                      icon: Icons.receipt_long_outlined,
                      label: 'Orders',
                      index: 1,
                      selected: state.selectedIndex == 1,
                    ),
                    _NavItem(
                      icon: Icons.add_circle_outline,
                      label: 'GTT+',
                      index: 2,
                      selected: state.selectedIndex == 2,
                    ),
                    _NavItem(
                      icon: Icons.pie_chart_outline,
                      label: 'Portfolio',
                      index: 3,
                      selected: state.selectedIndex == 3,
                    ),
                    _NavItem(
                      icon: Icons.account_balance_wallet_outlined,
                      label: 'Funds',
                      index: 4,
                      selected: state.selectedIndex == 4,
                    ),
                    _NavItem(
                      icon: Icons.person_outline,
                      label: 'Profile',
                      index: 5,
                      selected: state.selectedIndex == 5,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final bool selected;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.black : AppColors.grey.shade500;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => context.read<NavBloc>().add(ChangeNavTab(index)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 22, color: color),
            const SizedBox(height: 2),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: selected ? AppFontSize.s14 : AppFontSize.s13,
                  color: color,
                ),
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
