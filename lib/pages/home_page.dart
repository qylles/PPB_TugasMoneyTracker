import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import '../widgets/header_dashboard.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<Transaction> transactions = [
    Transaction(
      id: 1,
      title: 'Belanja Bulanan',
      category: 'Belanja',
      amount: 300000,
      type: 'expense',
      date: DateTime(2026, 12, 1),
    ),

    Transaction(
      id: 2,
      title: 'Makan Siang',
      category: 'Makanan',
      amount: 50000,
      type: 'expense',
      date: DateTime(2026, 12, 2),
    ),

    Transaction(
      id: 3,
      title: 'Freelance',
      category: 'Gaji',
      amount: 500000,
      type: 'income',
      date: DateTime(2026, 12, 3),
    ),

    Transaction(
      id: 4,
      title: 'Transportasi',
      category: 'Transportasi',
      amount: 150000,
      type: 'expense',
      date: DateTime(2026, 12, 4),
    ),

    Transaction(
      id: 5,
      title: 'Uang Saku',
      category: 'Pendidikan',
      amount: 2000000,
      type: 'income',
      date: DateTime(2026, 12, 5),
    ),

    // TRANSAKSI TAMBAHAN

    Transaction(
      id: 6,
      title: 'Bonus Proyek',
      category: 'Bonus',
      amount: 750000,
      type: 'income',
      date: DateTime(2026, 12, 6),
    ),

    Transaction(
      id: 7,
      title: 'Beli Buku',
      category: 'Pendidikan',
      amount: 100000,
      type: 'expense',
      date: DateTime(2026, 12, 7),
    ),

    Transaction(
      id: 8,
      title: 'Paket Internet',
      category: 'Tagihan',
      amount: 25000,
      type: 'expense',
      date: DateTime(2026, 12, 8),
    ),
  ];

  // TOTAL PEMASUKAN

  double get totalIncome {
    return transactions
        .where((t) => t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  // TOTAL PENGELUARAN

  double get totalExpense {
    return transactions
        .where((t) => !t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  // SALDO

  double get balance => totalIncome - totalExpense;

  // FORMAT RUPIAH

  String rupiah(double value) {
    final digits = value.round().toString();
    final buffer = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write('.');
      }

      buffer.write(digits[i]);
    }

    return 'Rp ${buffer.toString()}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      // APP BAR

      appBar: AppBar(
        title: const Text(
          'Money Tracker',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),

      // DASHBOARD

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // HEADER

            const HeaderDashboard(
              name: 'Mahasiswa',
              subtitle: 'Kelola keuanganmu dengan lebih baik',
            ),

            const SizedBox(height: 22),

            // KARTU SALDO

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF2563EB),
                    Color(0xFF1D4ED8),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [
                      const Icon(
                        Icons.account_balance_wallet,
                        color: Colors.white,
                      ),

                      const SizedBox(width: 8),

                      const Text(
                        'Saldo Saat Ini',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Text(
                    rupiah(balance),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'Saldo keuangan kamu',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // RINGKASAN PEMASUKAN DAN PENGELUARAN

            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 400) {
                  return Column(
                    children: [
                      SummaryCard(
                        title: 'Pemasukan',
                        amount: rupiah(totalIncome),
                        subtitle: 'Total uang masuk',
                        icon: Icons.arrow_upward,
                        color: Colors.green,
                        backgroundColor: Colors.green.shade50,
                      ),

                      const SizedBox(height: 12),

                      SummaryCard(
                        title: 'Pengeluaran',
                        amount: rupiah(totalExpense),
                        subtitle: 'Total uang keluar',
                        icon: Icons.arrow_downward,
                        color: Colors.red,
                        backgroundColor: Colors.red.shade50,
                      ),
                    ],
                  );
                }

                return Row(
                  children: [
                    Expanded(
                      child: SummaryCard(
                        title: 'Pemasukan',
                        amount: rupiah(totalIncome),
                        subtitle: 'Total uang masuk',
                        icon: Icons.arrow_upward,
                        color: Colors.green,
                        backgroundColor: Colors.green.shade50,
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: SummaryCard(
                        title: 'Pengeluaran',
                        amount: rupiah(totalExpense),
                        subtitle: 'Total uang keluar',
                        icon: Icons.arrow_downward,
                        color: Colors.red,
                        backgroundColor: Colors.red.shade50,
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 25),

            // JUDUL TRANSAKSI

            const Text(
              'Transaksi Terbaru',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // DAFTAR TRANSAKSI

            ...transactions.map(
              (transaction) => TransactionTile(
                transaction: transaction,
              ),
            ),
          ],
        ),
      ),

      // FLOATING ACTION BUTTON

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),

      // BOTTOM NAVIGATION

      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,

        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),

          NavigationDestination(
            icon: Icon(Icons.bar_chart),
            label: 'Analitik',
          ),

          NavigationDestination(
            icon: Icon(Icons.receipt_long),
            label: 'Transaksi',
          ),

          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}