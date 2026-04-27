import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/stock_model.dart';

abstract class EditWatchlistEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class InitEditWatchlist extends EditWatchlistEvent {
  final Watchlist watchlist;
  InitEditWatchlist(this.watchlist);
  @override
  List<Object?> get props => [watchlist];
}

class MoveStock extends EditWatchlistEvent {
  final int fromIndex;
  final int toIndex;
  MoveStock(this.fromIndex, this.toIndex);
  @override
  List<Object?> get props => [fromIndex, toIndex];
}

class SetDraggingIndex extends EditWatchlistEvent {
  final int? index;
  SetDraggingIndex(this.index);
  @override
  List<Object?> get props => [index];
}

class SetHoverIndex extends EditWatchlistEvent {
  final int? index;
  SetHoverIndex(this.index);
  @override
  List<Object?> get props => [index];
}

abstract class EditWatchlistState extends Equatable {
  @override
  List<Object?> get props => [];
}

class EditWatchlistInitial extends EditWatchlistState {}

class EditWatchlistReady extends EditWatchlistState {
  final Watchlist watchlist;
  final List<Stock> stocks;
  final int? draggingIndex;
  final int? hoverIndex;

  EditWatchlistReady({
    required this.watchlist,
    required this.stocks,
    this.draggingIndex,
    this.hoverIndex,
  });

  EditWatchlistReady copyWith({
    Watchlist? watchlist,
    List<Stock>? stocks,
    int? draggingIndex,
    bool clearDragging = false,
    int? hoverIndex,
    bool clearHover = false,
  }) {
    return EditWatchlistReady(
      watchlist: watchlist ?? this.watchlist,
      stocks: stocks ?? this.stocks,
      draggingIndex: clearDragging
          ? null
          : (draggingIndex ?? this.draggingIndex),
      hoverIndex: clearHover ? null : (hoverIndex ?? this.hoverIndex),
    );
  }

  @override
  List<Object?> get props => [watchlist, stocks, draggingIndex, hoverIndex];
}

class EditWatchlistBloc extends Bloc<EditWatchlistEvent, EditWatchlistState> {
  EditWatchlistBloc() : super(EditWatchlistInitial()) {
    on<InitEditWatchlist>(_onInit);
    on<MoveStock>(_onMove);
    on<SetDraggingIndex>(_onSetDragging);
    on<SetHoverIndex>(_onSetHover);
  }

  void _onInit(InitEditWatchlist event, Emitter<EditWatchlistState> emit) {
    emit(
      EditWatchlistReady(
        watchlist: event.watchlist,
        stocks: List.from(event.watchlist.stocks),
      ),
    );
  }

  void _onMove(MoveStock event, Emitter<EditWatchlistState> emit) {
    if (state is EditWatchlistReady) {
      final s = state as EditWatchlistReady;
      final list = List<Stock>.from(s.stocks);
      final item = list.removeAt(event.fromIndex);
      list.insert(event.toIndex, item);
      emit(s.copyWith(stocks: list, clearDragging: true, clearHover: true));
    }
  }

  void _onSetDragging(
    SetDraggingIndex event,
    Emitter<EditWatchlistState> emit,
  ) {
    if (state is EditWatchlistReady) {
      final s = state as EditWatchlistReady;
      if (event.index == null) {
        emit(s.copyWith(clearDragging: true));
      } else {
        emit(s.copyWith(draggingIndex: event.index));
      }
    }
  }

  void _onSetHover(SetHoverIndex event, Emitter<EditWatchlistState> emit) {
    if (state is EditWatchlistReady) {
      final s = state as EditWatchlistReady;
      if (event.index == null) {
        emit(s.copyWith(clearHover: true));
      } else {
        emit(s.copyWith(hoverIndex: event.index));
      }
    }
  }
}
