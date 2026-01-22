import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../order/provider/order_provider.dart';
import '../sedari/sedari_screen.dart';
import '../gabarit/gabarit_screen.dart';
import '../matelas/matelas_screen.dart';
import 'widgets/order_summary.dart';

/// Home Screen - Main application screen with tabs and order summary
/// Equivalent to React App.tsx
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 900;

            if (isWide) {
              return _buildWideLayout();
            } else {
              return _buildNarrowLayout();
            }
          },
        ),
      ),
    );
  }

  Widget _buildWideLayout() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Column(
              children: [
                _buildClientHeader(),
                const SizedBox(height: 24),
                _buildTabBar(),
                const SizedBox(height: 24),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: const [
                      SingleChildScrollView(child: SedariScreen()),
                      SingleChildScrollView(child: GabaritScreen()),
                      SingleChildScrollView(child: MatelasScreen()),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          SizedBox(
            width: 380,
            child: OrderSummary(onPrint: _handlePrint),
          ),
        ],
      ),
    );
  }

  Widget _buildNarrowLayout() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildClientHeader(),
                const SizedBox(height: 24),
                _buildTabBar(),
                const SizedBox(height: 24),
                AnimatedBuilder(
                  animation: _tabController,
                  builder: (context, _) {
                    switch (_tabController.index) {
                      case 0:
                        return const SedariScreen();
                      case 1:
                        return const GabaritScreen();
                      case 2:
                        return const MatelasScreen();
                      default:
                        return const SedariScreen();
                    }
                  },
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 400,
                  child: OrderSummary(onPrint: _handlePrint),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildClientHeader() {
    return Consumer<OrderProvider>(
      builder: (context, provider, _) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade100),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Wrap(
            spacing: 24,
            runSpacing: 16,
            children: [
              SizedBox(
                width: 250,
                child: _buildTextField(
                  label: 'NOM DU CLIENT',
                  placeholder: 'e.g. Rachid Belghazi',
                  value: provider.order.clientName,
                  onChanged: provider.setClientName,
                ),
              ),
              SizedBox(width: 250, child: _buildNotesField(provider)),
              SizedBox(width: 150, child: _buildDateField(provider)),
              _buildUrgentButton(provider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTextField({
    required String label,
    required String placeholder,
    required String value,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w900,
            color: Colors.grey.shade400,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade100, width: 2),
          ),
          child: TextField(
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: TextStyle(color: Colors.grey.shade400),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.all(16),
            ),
            controller: TextEditingController(text: value)
              ..selection = TextSelection.collapsed(offset: value.length),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildNotesField(OrderProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'NOTES GLOBALES',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w900,
            color: Colors.grey.shade400,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade100, width: 2),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                    hintText: 'e.g. Tissu Blanc Injah',
                    hintStyle: TextStyle(color: Colors.grey.shade400),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(16),
                  ),
                  controller: TextEditingController(text: provider.order.notes)
                    ..selection = TextSelection.collapsed(
                        offset: provider.order.notes.length),
                  onChanged: provider.setNotes,
                ),
              ),
              Container(
                margin: const EdgeInsets.only(right: 8),
                child: Material(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('AI Analysis feature coming soon!')),
                      );
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      child: Text(
                        '✨',
                        style: TextStyle(
                            fontSize: 18, color: Colors.blue.shade600),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDateField(OrderProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'DATE',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w900,
            color: Colors.grey.shade400,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2020),
              lastDate: DateTime(2030),
            );
            if (picked != null) {
              provider.setDate(
                '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}',
              );
            }
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade100, width: 2),
            ),
            child: Text(
              provider.order.date,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUrgentButton(OrderProvider provider) {
    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: GestureDetector(
        onTap: provider.toggleUrgent,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color:
                provider.isUrgent ? Colors.red.shade500 : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(16),
            boxShadow: provider.isUrgent
                ? [
                    BoxShadow(
                      color: Colors.red.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: Text(
              'URGENT',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: provider.isUrgent ? Colors.white : Colors.grey.shade400,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.blue.shade600,
        unselectedLabelColor: Colors.grey.shade500,
        labelStyle: const TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: 12,
          letterSpacing: 0.5,
        ),
        unselectedLabelStyle:
            const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        dividerColor: Colors.transparent,
        tabs: const [
          Tab(text: 'SALON SEDARI'),
          Tab(text: 'GABARIT CORNER'),
          Tab(text: 'MATELAS'),
        ],
      ),
    );
  }

  void _handlePrint() async {
    final provider = context.read<OrderProvider>();

    if (!provider.hasItems) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('La commande est vide.'),
          backgroundColor: Colors.orange.shade600,
        ),
      );
      return;
    }

    try {
      await provider.finalizeOrder();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Commande finalisée avec succès!'),
            backgroundColor: Colors.green.shade600,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur: $e'),
            backgroundColor: Colors.red.shade600,
          ),
        );
      }
    }
  }
}
