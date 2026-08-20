import 'package:assignment4/bloc/theme/theme_bloc.dart';
import 'package:assignment4/bloc/theme/theme_event.dart';
import 'package:assignment4/bloc/theme/theme_state.dart';
import 'package:assignment4/bloc/transaction_bloc.dart';
import 'package:assignment4/bloc/transaction_event.dart';
import 'package:assignment4/bloc/transaction_state.dart';
import 'package:assignment4/widgets/balance_card.dart';
import 'package:assignment4/widgets/filter_section.dart';
import 'package:assignment4/widgets/portfolio_chart.dart';
import 'package:assignment4/widgets/transaction_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:assignment4/widgets/bottom_navigation.dart';
import 'add_transaction_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<TransactionBloc>().add(LoadTransactions());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
          );
          context.read<TransactionBloc>().add(LoadTransactions());
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: const BottomNavigationWidget(),
      body: BlocBuilder<TransactionBloc, TransactionState>(
        builder: (context, state) {
          if (state is TransactionLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is TransactionError) {
            return Center(child: Text(state.message));
          }
          if (state is TransactionLoaded) {
            return CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverAppBar(
                  title: const Text(
                    "My Wallet",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  floating: false,
                  stretch: true,
                  surfaceTintColor: Colors.transparent,
                  scrolledUnderElevation: 2,
                  expandedHeight: 500,
                  pinned: true,
                  elevation: 0,
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  actions: [
                    IconButton(
                      onPressed: () {
                        context.read<ThemeBloc>().add(ToggleThemeEvent());
                      },
                      icon: Icon(
                        context.watch<ThemeBloc>().state is ThemeDark
                            ? Icons.light_mode
                            : Icons.dark_mode,
                      ),
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                      child:  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 20),

                        Text(
                          "Good Morning",
                          style: Theme.of(context).textTheme.titleMedium,
                        ),

                        const SizedBox(height: 6),

                        Text(
                          "Gourishankar 👋",
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 16),

                        BalanceCard(
                          transactions: state.transactions,
                        ),
                      ],
                    ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PortfolioChart(transactions: state.transactions),
                        const SizedBox(height: 25),
                        Text(
                          "Filter",
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 15),
                        FilterSection(
                          selected: state.selectedFilter,
                          onChanged: (filter) {
                            context.read<TransactionBloc>().add(
                              FilterTransactions(filter),
                            );
                          },
                        ),
                        const SizedBox(height: 30),
                        Text(
                          "Recent Transactions",
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final transaction = state.transactions[index];
                    return TransactionTile(transaction: transaction);
                  }, childCount: state.transactions.length),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
