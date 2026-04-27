import 'package:equatable/equatable.dart';

class MarketIndex extends Equatable {
  final String name;
  final double value;
  final double change;
  final double changePercent;

  const MarketIndex({
    required this.name,
    required this.value,
    required this.change,
    required this.changePercent,
  });

  bool get isPositive => change >= 0;

  @override
  List<Object?> get props => [name, value, change, changePercent];
}
