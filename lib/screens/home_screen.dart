import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_assignment/Utils/app_colors.dart';
import '../blocs/stocks/nav_bloc.dart';
import '../widgets/bottom_nav_bar.dart';
import 'watchlist_screen.dart';
import 'placeholder_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: BlocBuilder<NavBloc, NavState>(
          builder: (context, state) {
            return IndexedStack(
              index: state.selectedIndex,
              children: const [
                WatchlistScreen(),
                PlaceholderScreen(
                  title: 'Orders',
                  icon: Icons.receipt_long_outlined,
                ),
                PlaceholderScreen(
                  title: 'GTT+',
                  icon: Icons.add_circle_outline,
                ),
                PlaceholderScreen(
                  title: 'Portfolio',
                  icon: Icons.pie_chart_outline,
                ),
                PlaceholderScreen(
                  title: 'Funds',
                  icon: Icons.account_balance_wallet_outlined,
                ),
                PlaceholderScreen(title: 'Profile', icon: Icons.person_outline),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: const AppBottomNavBar(),
    );
  }
}
