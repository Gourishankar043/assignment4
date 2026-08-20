import 'package:assignment4/models/transaction_model.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PortfolioChart extends StatelessWidget {
  final List<TransactionModel> transactions;

  const PortfolioChart({
    super.key,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    double total = 0;

    final List<FlSpot> spots = [];

    for (int i = 0; i < transactions.length; i++) {
      if (transactions[i].type == "Income") {
        total += transactions[i].amount;
      } else {
        total -= transactions[i].amount;
      }

      spots.add(
        FlSpot(
          i.toDouble(),
          total,
        ),
      );
    }

    if (spots.isEmpty) {
      spots.add(const FlSpot(0, 0));
    }

    final profit = total >= 0;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [

                Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Portfolio Performance",
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 3),

                    const Text(
                      "Last Transactions",
                    ),

                  ],
                ),

                Text(
                  "${profit ? "+" : "-"}₹${total.abs().toStringAsFixed(0)}",
                  style: TextStyle(
                    color: profit
                        ? Colors.green
                        : Colors.red,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

              ],
            ),

            const SizedBox(height: 25),

            SizedBox(
              height: 180,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                  ),
                  borderData: FlBorderData(
                    show: false,
                  ),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles:
                      SideTitles(
                        showTitles: false,
                      ),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles:
                      SideTitles(
                        showTitles: false,
                      ),
                    ),
                    topTitles: AxisTitles(
                      sideTitles:
                      SideTitles(
                        showTitles: false,
                      ),
                    ),
                    bottomTitles:
                    AxisTitles(
                      sideTitles:
                      SideTitles(
                        showTitles: false,
                      ),
                    ),
                  ),
                  lineBarsData: [

                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      barWidth: 4,
                      color: Colors.blue,
                      dotData:
                      FlDotData(
                        show: false,
                      ),
                    ),

                  ],
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}