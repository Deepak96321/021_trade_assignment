import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_assignment/Utils/constant.dart';
import '../Utils/app_colors.dart';
import '../Utils/app_fontsize.dart';
import '../blocs/watchlist/watchlist_bloc.dart';

class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({super.key});
  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.grey.shade100,
          borderRadius: BorderRadius.circular(4),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(0.15),
              blurRadius: 7,
              spreadRadius: 0.5,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: TextField(
          controller: searchController,
          onChanged: (query) {
            context.read<WatchlistBloc>().add(SearchStocks(query));
          },
          style: const TextStyle(fontSize: AppFontSize.s14),
          decoration: InputDecoration(
            hintText: 'Search for instruments',
            hintStyle: TextStyle(
              fontSize: AppFontSize.s16,
              color: AppColors.grey,
            ),

            prefixIcon: Icon(Icons.search, size: 22, color: AppColors.grey),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 35,
              minHeight: 20,
            ),

            suffixIcon: searchController.text.isNotEmpty
                ? GestureDetector(
                    onTap: () {
                      searchController.clear();
                      context.read<WatchlistBloc>().add(SearchStocks(''));
                      setState(() {});
                    },
                    child: Icon(
                      Icons.close,
                      size: 18,
                      color: AppColors.grey.shade500,
                    ),
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
          ),
          onTap: () => setState(() {}),
        ),
      ),
    );
  }
}
