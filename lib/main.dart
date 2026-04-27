import 'package:flutter/material.dart';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'Utils/app_colors.dart';
import 'blocs/market/market_bloc.dart';
import 'blocs/watchlist/watchlist_bloc.dart';
import 'blocs/stocks/nav_bloc.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const ZerodhaApp());
}

class ZerodhaApp extends StatelessWidget {
  const ZerodhaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MarketBloc()..add(LoadMarketData())),
        BlocProvider(create: (_) => WatchlistBloc()..add(LoadWatchlists())),
        BlocProvider(create: (_) => NavBloc()),
      ],
      child: MaterialApp(
        title: 'Kite by Zerodha',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF387ED1),
            background: AppColors.white,
            surface: AppColors.white,
          ),
          scaffoldBackgroundColor: AppColors.white,
          fontFamily: 'Roboto',
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.white,
            surfaceTintColor: AppColors.white,
            elevation: 0,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
