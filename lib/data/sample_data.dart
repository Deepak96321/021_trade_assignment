import '../models/stock_model.dart';
import '../models/market_model.dart';

class SampleData {
  static List<MarketIndex> get marketIndices => [
    const MarketIndex(
      name: 'SENSEX 18TH SEP 80000 CE',
      value: 73648.62,
      change: 243.55,
      changePercent: 0.33,
    ),
    const MarketIndex(
      name: 'NIFTY',
      value: 22326.90,
      change: -80.10,
      changePercent: -0.36,
    ),
  ];

  static List<Watchlist> get watchlists => [
    Watchlist(
      id: 'wl1',
      name: 'Watchlist 1',
      stocks: [
        const Stock(
          symbol: 'RELIANCE',
          exchange: 'NSE',
          segment: 'EQ',
          price: 1374.10,
          change: -4.40,
          changePercent: -0.31,
        ),
        const Stock(
          symbol: 'HDFC BANK',
          exchange: 'NSE',
          segment: 'EQ',
          price: 3892.45,
          change: 32.15,
          changePercent: 0.83,
        ),
        const Stock(
          symbol: 'ASIAN PAINT',
          exchange: 'NSE',
          segment: 'EQ',
          price: 1456.70,
          change: -12.30,
          changePercent: -0.84,
        ),

        const Stock(
          symbol: 'NIFTY IT',
          exchange: 'IDX',
          segment: 'IDX',
          price: 34215.80,
          change: 215.40,
          changePercent: 0.63,
        ),

        const Stock(
          symbol: 'RELIANCE SEP 1880 CE',
          exchange: 'NSE',
          segment: 'Monthly',
          price: 28.75,
          change: -3.20,
          changePercent: -10.02,
        ),

        const Stock(
          symbol: 'RELIANCE SEP 1370 CE',
          exchange: 'NSE',
          segment: 'Monthly',
          price: 112.40,
          change: 8.90,
          changePercent: 8.60,
        ),
        const Stock(
          symbol: 'MRF',
          exchange: 'NSE',
          segment: 'EQ',
          price: 478.35,
          change: 3.75,
          changePercent: 0.79,
        ),
        const Stock(
          symbol: 'MRF',
          exchange: 'BSE',
          segment: 'EQ',
          price: 6834.20,
          change: -45.80,
          changePercent: -0.67,
        ),
      ],
    ),
    Watchlist(
      id: 'wl2',
      name: 'Watchlist 2',
      stocks: [
        const Stock(
          symbol: 'TATAMOTORS',
          exchange: 'NSE',
          segment: 'EQ',
          price: 934.60,
          change: 14.20,
          changePercent: 1.54,
        ),
        const Stock(
          symbol: 'MARUTI',
          exchange: 'NSE',
          segment: 'EQ',
          price: 12456.80,
          change: -89.40,
          changePercent: -0.71,
        ),
        const Stock(
          symbol: 'M&M',
          exchange: 'NSE',
          segment: 'EQ',
          price: 1987.35,
          change: 23.15,
          changePercent: 1.18,
        ),
        const Stock(
          symbol: 'HEROMOTOCO',
          exchange: 'NSE',
          segment: 'EQ',
          price: 4312.70,
          change: -18.60,
          changePercent: -0.43,
        ),
        const Stock(
          symbol: 'BAJAJ-AUTO',
          exchange: 'NSE',
          segment: 'EQ',
          price: 8756.40,
          change: 56.30,
          changePercent: 0.65,
        ),
      ],
    ),
    Watchlist(
      id: 'wl3',
      name: 'Watchlist 3',
      stocks: [
        const Stock(
          symbol: 'SUNPHARMA',
          exchange: 'NSE',
          segment: 'EQ',
          price: 1623.45,
          change: 9.80,
          changePercent: 0.61,
        ),
        const Stock(
          symbol: 'DRREDDY',
          exchange: 'NSE',
          segment: 'EQ',
          price: 6234.75,
          change: -34.20,
          changePercent: -0.55,
        ),
        const Stock(
          symbol: 'CIPLA',
          exchange: 'NSE',
          segment: 'EQ',
          price: 1456.90,
          change: 12.45,
          changePercent: 0.86,
        ),
        const Stock(
          symbol: 'DIVISLAB',
          exchange: 'NSE',
          segment: 'EQ',
          price: 3876.20,
          change: -28.70,
          changePercent: -0.74,
        ),
      ],
    ),
  ];
}
