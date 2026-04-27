import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../Utils/app_fontsize.dart';
import '../Utils/constant.dart';
import '../Utils/app_colors.dart';
import '../blocs/watchlist/watchlist_bloc.dart';
import '../screens/edit_watchlist_screen.dart';

class SortBar extends StatelessWidget {
  const SortBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        if (state is! WatchlistLoaded) return const SizedBox.shrink();
        return Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onTap: () {
              searchController.clear();
              FocusScope.of(context).unfocus();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: context.read<WatchlistBloc>(),
                    child: EditWatchlistScreen(
                      watchlist: state.selectedWatchlist,
                    ),
                  ),
                ),
              );
            },

            child: Container(
              decoration: BoxDecoration(
                color: AppColors.grey.shade400.withOpacity(0.5),
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.tune, size: 22, color: AppColors.black),
                  const SizedBox(width: 8),
                  Text(
                    'Sort by',
                    style: TextStyle(
                      fontSize: AppFontSize.s14,
                      color: AppColors.black,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
