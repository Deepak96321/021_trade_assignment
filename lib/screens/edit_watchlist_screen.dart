import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../Utils/app_colors.dart';
import '../Utils/app_fontsize.dart';
import '../blocs/watchlist/watchlist_bloc.dart';
import '../blocs/watchlist/edit_watchlist_bloc.dart';
import '../models/stock_model.dart';

class EditWatchlistScreen extends StatelessWidget {
  final Watchlist watchlist;
  const EditWatchlistScreen({super.key, required this.watchlist});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EditWatchlistBloc()..add(InitEditWatchlist(watchlist)),
      child: _EditWatchlistView(watchlist: watchlist),
    );
  }
}

class _EditWatchlistView extends StatefulWidget {
  final Watchlist watchlist;
  const _EditWatchlistView({required this.watchlist});

  @override
  State<_EditWatchlistView> createState() => _EditWatchlistViewState();
}

class _EditWatchlistViewState extends State<_EditWatchlistView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Edit ${widget.watchlist.name}',
          style: const TextStyle(
            color: AppColors.black87,
            fontSize: AppFontSize.s18,
          ),
        ),
      ),

      body: BlocBuilder<EditWatchlistBloc, EditWatchlistState>(
        builder: (context, state) {
          if (state is! EditWatchlistReady) {
            return const Center(child: CircularProgressIndicator());
          }

          final stocks = state.stocks;

          return Column(
            children: [
              Container(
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${widget.watchlist.name}',
                      style: TextStyle(
                        fontSize: AppFontSize.s13,
                        color: AppColors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Icon(Icons.edit, size: 16, color: AppColors.black54),
                  ],
                ),
              ),

              Expanded(child: _DraggableStockList(stocks: stocks)),

              _BottomButtons(watchlist: widget.watchlist),
            ],
          );
        },
      ),
    );
  }
}

class _DraggableStockList extends StatelessWidget {
  final List<Stock> stocks;

  const _DraggableStockList({super.key, required this.stocks});

  @override
  Widget build(BuildContext context) {
    return ReorderableListView.builder(
      itemCount: stocks.length,
      buildDefaultDragHandles: false,
      onReorder: (oldIndex, newIndex) {
        if (newIndex > oldIndex) newIndex--;

        context.read<EditWatchlistBloc>().add(MoveStock(oldIndex, newIndex));
      },
      itemBuilder: (context, index) {
        final stock = stocks[index];

        return Column(
          key: ValueKey(
            "${stock.symbol}_${stock.exchange}_${stock.segment}_$index",
          ),
          children: [
            ReorderableDragStartListener(
              index: index,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Image.asset("assets/lines.png", height: 18, width: 18),
                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        stock.symbol,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: AppFontSize.s16,
                          color: AppColors.black54,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    GestureDetector(
                      onTap: () {},
                      child: const Icon(
                        Icons.delete,
                        size: 19,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Divider(height: 1, thickness: 1, color: AppColors.grey.shade200),
          ],
        );
        ;
      },
    );
  }
}

class _BottomButtons extends StatelessWidget {
  final Watchlist watchlist;
  const _BottomButtons({required this.watchlist});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditWatchlistBloc, EditWatchlistState>(
      builder: (context, editState) {
        return Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border(top: BorderSide(color: AppColors.grey.shade200)),
          ),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.black87),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Edit other watchlists',
                    style: TextStyle(
                      color: AppColors.black87,
                      fontWeight: FontWeight.w500,
                      fontSize: AppFontSize.s16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (editState is EditWatchlistReady) {
                      context.read<WatchlistBloc>().add(
                        SaveWatchlistOrder(watchlist.id, editState.stocks),
                      );
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.black87,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Save Watchlist',
                    style: TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: AppFontSize.s16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
