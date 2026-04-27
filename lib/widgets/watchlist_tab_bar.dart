import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../Utils/app_fontsize.dart';
import '../Utils/constant.dart';
import '../Utils/app_colors.dart';
import '../blocs/watchlist/watchlist_bloc.dart';

class WatchlistTabBar extends StatelessWidget {
  const WatchlistTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        if (state is! WatchlistLoaded) return const SizedBox.shrink();

        final tabs = state.watchlists.map((e) => e.name).toList();

        return DefaultTabController(
          length: tabs.length,
          initialIndex: state.selectedIndex,
          child: Builder(
            builder: (context) {
              final TabController tabController = DefaultTabController.of(
                context,
              );

              tabController.addListener(() {
                if (!tabController.indexIsChanging) {
                  searchController.clear();
                  FocusScope.of(context).unfocus();
                  context.read<WatchlistBloc>().add(
                    SelectWatchlist(tabController.index),
                  );
                }
              });

              return Container(
                color: AppColors.white,
                child: Column(
                  children: [
                    TabBar(
                      tabAlignment: TabAlignment.start,
                      controller: tabController,
                      isScrollable: true,

                      labelColor: AppColors.black,
                      unselectedLabelColor: AppColors.grey.shade600,
                      labelStyle: const TextStyle(
                        fontSize: AppFontSize.s16,
                        fontWeight: FontWeight.w500,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontSize: AppFontSize.s16,
                        fontWeight: FontWeight.w400,
                      ),

                      indicatorSize: TabBarIndicatorSize.label,

                      indicator: UnderlineTabIndicator(
                        borderSide: const BorderSide(
                          width: 3,
                          color: AppColors.black,
                        ),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                      ),

                      tabs: tabs.map((name) => Tab(text: name)).toList(),
                    ),

                    Divider(
                      height: 0.5,
                      color: AppColors.grey.withOpacity(0.1),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
