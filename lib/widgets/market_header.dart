import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_assignment/Utils/app_colors.dart';
import '../Utils/app_fontsize.dart';
import '../blocs/market/market_bloc.dart';
import '../models/market_model.dart';

class MarketHeader extends StatelessWidget {
  const MarketHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketBloc, MarketState>(
      builder: (context, state) {
        if (state is! MarketLoaded) return const SizedBox.shrink();
        final indices = state.indices;
        return Container(
          height: 65,
          color: AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _IndexWidget(
                index: indices[0],
                child: const Align(
                  alignment: Alignment.topCenter,
                  child: Text(
                    "BSE",
                    style: const TextStyle(
                      fontSize: AppFontSize.s11,
                      color: AppColors.black,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
              Container(
                width: 1.5,
                height: 60,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                color: AppColors.grey.shade300,
              ),
              _IndexWidget(
                index: indices[1],
                child: Align(
                  alignment: Alignment.center,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      height: 12,
                      width: 14,
                      child: Image.asset("assets/right-arrow.png"),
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

class _IndexWidget extends StatelessWidget {
  final MarketIndex index;
  final Widget child;
  const _IndexWidget({required this.index, required this.child});

  @override
  Widget build(BuildContext context) {
    final color = index.isPositive ? AppColors.green : AppColors.red;

    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text(
                    index.name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: AppFontSize.s14,
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),

                RichText(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: _formatNumber(index.value),
                        style: const TextStyle(
                          fontSize: AppFontSize.s12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.black87,
                        ),
                      ),
                      const WidgetSpan(child: SizedBox(width: 6)),

                      TextSpan(
                        text:
                            '${index.change.toStringAsFixed(2)} (${index.changePercent.abs().toStringAsFixed(2)}%)',
                        style: TextStyle(
                          fontSize: AppFontSize.s11,
                          fontWeight: FontWeight.w500,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Align(alignment: Alignment.center, child: child),
        ],
      ),
    );
  }

  String _formatNumber(double value) {
    if (value >= 1000) {
      final parts = value.toStringAsFixed(2).split('.');
      final intPart = parts[0];
      final decPart = parts[1];
      final formatted = _addCommas(intPart);
      return '$formatted.$decPart';
    }
    return value.toStringAsFixed(2);
  }

  String _addCommas(String s) {
    if (s.length <= 3) return s;
    final result = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0) {
        final fromRight = s.length - i;
        if (fromRight == 3 || (fromRight > 3 && (fromRight - 3) % 2 == 0)) {
          result.write(',');
        }
      }
      result.write(s[i]);
    }
    return result.toString();
  }
}
