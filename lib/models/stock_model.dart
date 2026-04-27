import 'package:equatable/equatable.dart';

class Stock extends Equatable {
  final String symbol;
  final String exchange;
  final String segment;
  final double price;
  final double change;
  final double changePercent;

  const Stock({
    required this.symbol,
    required this.exchange,
    required this.segment,
    required this.price,
    required this.change,
    required this.changePercent,
  });

  bool get isPositive => change >= 0;

  Stock copyWith({
    String? symbol,
    String? exchange,
    String? segment,
    double? price,
    double? change,
    double? changePercent,
  }) {
    return Stock(
      symbol: symbol ?? this.symbol,
      exchange: exchange ?? this.exchange,
      segment: segment ?? this.segment,
      price: price ?? this.price,
      change: change ?? this.change,
      changePercent: changePercent ?? this.changePercent,
    );
  }

  @override
  List<Object?> get props => [
    symbol,
    exchange,
    segment,
    price,
    change,
    changePercent,
  ];
}

class Watchlist extends Equatable {
  final String id;
  final String name;
  final List<Stock> stocks;

  const Watchlist({required this.id, required this.name, required this.stocks});

  Watchlist copyWith({String? id, String? name, List<Stock>? stocks}) {
    return Watchlist(
      id: id ?? this.id,
      name: name ?? this.name,
      stocks: stocks ?? this.stocks,
    );
  }

  @override
  List<Object?> get props => [id, name, stocks];
}
