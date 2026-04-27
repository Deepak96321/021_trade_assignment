import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/market_model.dart';
import '../../data/sample_data.dart';

abstract class MarketEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadMarketData extends MarketEvent {}

abstract class MarketState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MarketInitial extends MarketState {}

class MarketLoaded extends MarketState {
  final List<MarketIndex> indices;
  MarketLoaded(this.indices);
  @override
  List<Object?> get props => [indices];
}

class MarketBloc extends Bloc<MarketEvent, MarketState> {
  MarketBloc() : super(MarketInitial()) {
    on<LoadMarketData>(_onLoad);
  }

  void _onLoad(LoadMarketData event, Emitter<MarketState> emit) {
    emit(MarketLoaded(SampleData.marketIndices));
  }
}
