import 'package:flutter/material.dart';
import '../Utils/app_colors.dart';
import '../Utils/app_fontsize.dart';
import '../models/stock_model.dart';

class StockTile extends StatelessWidget {
  final Stock stock;
  const StockTile({super.key, required this.stock});

  String _formatPrice(double price) {
    if (price >= 1000) {
      final parts = price.toStringAsFixed(2).split('.');
      final intPart = parts[0];
      final decPart = parts[1];
      final buf = StringBuffer();
      for (int i = 0; i < intPart.length; i++) {
        if (i > 0) {
          final fromRight = intPart.length - i;
          if (fromRight == 3 || (fromRight > 3 && (fromRight - 3) % 2 == 0)) {
            buf.write(',');
          }
        }
        buf.write(intPart[i]);
      }
      return '${buf.toString()}.$decPart';
    }
    return price.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    final isPositive = stock.isPositive;
    final color = isPositive ? AppColors.green : AppColors.red;
    final changeStr =
        '${stock.change.toStringAsFixed(2)} (${stock.changePercent.toStringAsFixed(2)}%)';

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.grey.shade200, width: 1),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stock.symbol,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: AppFontSize.s16,
                      color: AppColors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    stock.exchange.toString().toLowerCase() ==
                            stock.segment.toString().toLowerCase()
                        ? stock.exchange.toString()
                        : '${stock.exchange} | ${stock.segment}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: AppFontSize.s12,
                      color: AppColors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 10),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _formatPrice(stock.price),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: AppFontSize.s14,
                    color: color,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  changeStr,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: AppFontSize.s12,
                    color: AppColors.grey.shade500,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
