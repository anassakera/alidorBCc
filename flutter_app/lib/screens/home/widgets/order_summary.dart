import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../order/model/models.dart';
import '../../order/provider/order_provider.dart';

/// Order Summary Widget - Displays current order items
/// Equivalent to React Summary.tsx
class OrderSummary extends StatelessWidget {
  final VoidCallback onPrint;

  const OrderSummary({super.key, required this.onPrint});

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderProvider>(
      builder: (context, orderProvider, _) {
        final order = orderProvider.order;

        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade200, width: 3),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(order),
              const SizedBox(height: 20),
              _buildClientInfo(order),
              const SizedBox(height: 20),
              Expanded(child: _buildItemsList(context, order, orderProvider)),
              if (order.items.isNotEmpty) _buildFooter(order, orderProvider),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(Order order) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'VOTRE COMMANDE',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: Color(0xFF0F172A),
            letterSpacing: 0.5,
          ),
        ),
        if (order.isUrgent)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.red.shade500,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'URGENT',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildClientInfo(Order order) {
    return Container(
      padding: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CLIENT',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: Colors.grey.shade400,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  order.clientName.isEmpty
                      ? 'CLIENT SANS NOM'
                      : order.clientName.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'DATE DE COMMANDE',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: Colors.grey.shade400,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                order.date,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItemsList(
    BuildContext context,
    Order order,
    OrderProvider provider,
  ) {
    if (order.items.isEmpty) {
      return Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey.shade300,
              width: 2,
              strokeAlign: BorderSide.strokeAlignCenter,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            'AUCUN ARTICLE AJOUTÉ',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade400,
              letterSpacing: 2,
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: order.items.length,
      itemBuilder: (context, index) {
        final item = order.items[index];
        return _OrderItemCard(
          item: item,
          index: index,
          onRemove: () => provider.removeItem(item.id),
        );
      },
    );
  }

  Widget _buildFooter(Order order, OrderProvider provider) {
    return Column(
      children: [
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.only(top: 16),
          decoration: BoxDecoration(
            border:
                Border(top: BorderSide(color: Colors.grey.shade200, width: 2)),
          ),
          child: Column(
            children: [
              if (order.notes.isNotEmpty)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.yellow.shade200),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Remarques Production: ',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.yellow.shade800,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          order.notes,
                          style: TextStyle(
                            fontSize: 12,
                            fontStyle: FontStyle.italic,
                            color: Colors.yellow.shade800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: provider.isLoading ? null : onPrint,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade600,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 6,
                  ),
                  icon: provider.isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.check, size: 24),
                  label: Text(
                    provider.isLoading
                        ? 'TRAITEMENT...'
                        : 'IMPRIMER LE BON (PDF)',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                      letterSpacing: 0.5,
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
}

/// Individual Order Item Card
class _OrderItemCard extends StatelessWidget {
  final OrderItem item;
  final int index;
  final VoidCallback onRemove;

  const _OrderItemCard({
    required this.item,
    required this.index,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildItemHeader(),
              const SizedBox(height: 8),
              _buildItemDetails(),
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: InkWell(
              onTap: onRemove,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(
                  Icons.delete_outline,
                  size: 20,
                  color: Colors.grey.shade300,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemHeader() {
    Color badgeColor;
    String badgeText;

    switch (item) {
      case SedariGroup():
        badgeColor = Colors.blue.shade600;
        badgeText = 'SEDARI #${index + 1}';
      case GabaritCorner():
        badgeColor = Colors.purple.shade600;
        badgeText = 'GABARIT #${index + 1}';
      case Matelas():
        badgeColor = Colors.green.shade600;
        badgeText = 'MATELAS #${index + 1}';
    }

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: badgeColor,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            badgeText,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(child: _buildMainInfo()),
      ],
    );
  }

  Widget _buildMainInfo() {
    switch (item) {
      case final SedariGroup sedari:
        return Text(
          'Largur ${sedari.width.toStringAsFixed(0)} x Epaisseur ${sedari.thickness.toStringAsFixed(0)} • ${sedari.density.value}',
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            color: Color(0xFF1E293B),
          ),
        );
      case final GabaritCorner gabarit:
        return Text(
          '${gabarit.shapeType.displayName} (${gabarit.density.value}) - H:${gabarit.thickness.toStringAsFixed(0)}',
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            color: Color(0xFF1E293B),
          ),
        );
      case final Matelas matelas:
        return Text(
          '${matelas.width.toStringAsFixed(0)}x${matelas.length.toStringAsFixed(0)} • ${matelas.quality.value} • ${matelas.density.value} • ${matelas.matelasColor.value}',
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            color: Color(0xFF1E293B),
          ),
        );
    }
  }

  Widget _buildItemDetails() {
    switch (item) {
      case final SedariGroup sedari:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: sedari.pieces.map((p) {
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${p.length.toStringAsFixed(0)} cm',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'x${p.qty}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade400,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            if (sedari.options.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 4,
                children: sedari.options.map((opt) {
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      opt.value,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        );
      case final GabaritCorner gabarit:
        final activeSides = gabarit.sides.getActiveSides();
        return Text(
          'Côtés: ${activeSides.entries.map((e) => '${e.key}:${e.value.toStringAsFixed(0)}').join(', ')}',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade500,
          ),
        );
      case Matelas():
        return const SizedBox.shrink();
    }
  }
}
