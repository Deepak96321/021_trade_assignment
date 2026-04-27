import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../Utils/app_colors.dart';
import '../Utils/app_fontsize.dart';
import '../blocs/watchlist/watchlist_bloc.dart';
import '../widgets/market_header.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/watchlist_tab_bar.dart';
import '../widgets/sort_bar.dart';
import '../widgets/stock_tile.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const MarketHeader(),
        SizedBox(height: 4),
        const SearchBarWidget(),
        const WatchlistTabBar(),
        const SortBar(),
        Divider(height: 1, color: AppColors.grey.shade200),
        Expanded(
          child: BlocBuilder<WatchlistBloc, WatchlistState>(
            builder: (context, state) {
              if (state is WatchlistInitial) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is WatchlistLoaded) {
                final stocks = state.filteredStocks;
                if (stocks.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 48,
                          color: AppColors.grey.shade300,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No stocks found',
                          style: TextStyle(
                            color: AppColors.grey.shade500,
                            fontSize: AppFontSize.s14,
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: stocks.length,
                  itemBuilder: (context, index) =>
                      StockTile(stock: stocks[index]),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
