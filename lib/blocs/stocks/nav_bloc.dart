import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

abstract class NavEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ChangeNavTab extends NavEvent {
  final int index;
  ChangeNavTab(this.index);
  @override
  List<Object?> get props => [index];
}

class NavState extends Equatable {
  final int selectedIndex;
  NavState(this.selectedIndex);
  @override
  List<Object?> get props => [selectedIndex];
}

class NavBloc extends Bloc<NavEvent, NavState> {
  NavBloc() : super(NavState(0)) {
    on<ChangeNavTab>((event, emit) => emit(NavState(event.index)));
  }
}
