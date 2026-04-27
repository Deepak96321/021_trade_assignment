import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/stock_model.dart';
import '../../data/sample_data.dart';

abstract class WatchlistEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadWatchlists extends WatchlistEvent {}

class SelectWatchlist extends WatchlistEvent {
  final int index;
  SelectWatchlist(this.index);
  @override
  List<Object?> get props => [index];
}

class SearchStocks extends WatchlistEvent {
  final String query;
  SearchStocks(this.query);
  @override
  List<Object?> get props => [query];
}

class ReorderStocksInWatchlist extends WatchlistEvent {
  final String watchlistId;
  final List<Stock> reorderedStocks;
  ReorderStocksInWatchlist(this.watchlistId, this.reorderedStocks);
  @override
  List<Object?> get props => [watchlistId, reorderedStocks];
}

class SaveWatchlistOrder extends WatchlistEvent {
  final String watchlistId;
  final List<Stock> orderedStocks;
  SaveWatchlistOrder(this.watchlistId, this.orderedStocks);
  @override
  List<Object?> get props => [watchlistId, orderedStocks];
}

abstract class WatchlistState extends Equatable {
  @override
  List<Object?> get props => [];
}

class WatchlistInitial extends WatchlistState {}

class WatchlistLoaded extends WatchlistState {
  final List<Watchlist> watchlists;
  final int selectedIndex;
  final String searchQuery;

  WatchlistLoaded({
    required this.watchlists,
    required this.selectedIndex,
    this.searchQuery = '',
  });

  Watchlist get selectedWatchlist => watchlists[selectedIndex];

  List<Stock> get filteredStocks {
    final stocks = selectedWatchlist.stocks;
    if (searchQuery.isEmpty) return stocks;
    return stocks
        .where(
          (s) => s.symbol.toLowerCase().contains(searchQuery.toLowerCase()),
        )
        .toList();
  }

  WatchlistLoaded copyWith({
    List<Watchlist>? watchlists,
    int? selectedIndex,
    String? searchQuery,
  }) {
    return WatchlistLoaded(
      watchlists: watchlists ?? this.watchlists,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [watchlists, selectedIndex, searchQuery];
}

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(WatchlistInitial()) {
    on<LoadWatchlists>(_onLoad);
    on<SelectWatchlist>(_onSelect);
    on<SearchStocks>(_onSearch);
    on<ReorderStocksInWatchlist>(_onReorder);
    on<SaveWatchlistOrder>(_onSave);
  }

  void _onLoad(LoadWatchlists event, Emitter<WatchlistState> emit) {
    emit(WatchlistLoaded(watchlists: SampleData.watchlists, selectedIndex: 0));
  }

  void _onSelect(SelectWatchlist event, Emitter<WatchlistState> emit) {
    if (state is WatchlistLoaded) {
      final s = state as WatchlistLoaded;
      emit(s.copyWith(selectedIndex: event.index, searchQuery: ''));
    }
  }

  void _onSearch(SearchStocks event, Emitter<WatchlistState> emit) {
    if (state is WatchlistLoaded) {
      final s = state as WatchlistLoaded;
      emit(s.copyWith(searchQuery: event.query));
    }
  }

  void _onReorder(
    ReorderStocksInWatchlist event,
    Emitter<WatchlistState> emit,
  ) {
    if (state is WatchlistLoaded) {
      final s = state as WatchlistLoaded;
      final updated = s.watchlists.map((wl) {
        if (wl.id == event.watchlistId) {
          return wl.copyWith(stocks: event.reorderedStocks);
        }
        return wl;
      }).toList();
      emit(s.copyWith(watchlists: updated));
    }
  }

  void _onSave(SaveWatchlistOrder event, Emitter<WatchlistState> emit) {
    if (state is WatchlistLoaded) {
      final s = state as WatchlistLoaded;
      final updated = s.watchlists.map((wl) {
        if (wl.id == event.watchlistId) {
          return wl.copyWith(stocks: event.orderedStocks);
        }
        return wl;
      }).toList();
      emit(s.copyWith(watchlists: updated));
    }
  }
}
