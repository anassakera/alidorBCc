import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'provider/matelas_provider.dart';
import '../order/provider/order_provider.dart';
import '../order/model/models.dart';
import '../order/data/order_constants.dart';

/// Matelas Screen - Main UI for configuring standard mattresses
/// Equivalent to React MatelasModule.tsx
class MatelasScreen extends StatelessWidget {
  const MatelasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MatelasProvider(),
      child: const _MatelasScreenContent(),
    );
  }
}

class _MatelasScreenContent extends StatelessWidget {
  const _MatelasScreenContent();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 24),
          _buildFormFields(context),
          const SizedBox(height: 24),
          _buildAddButton(context),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: const Text(
        'MODULE MATELAS STANDARD',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w900,
          color: Color(0xFF1E293B),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildFormFields(BuildContext context) {
    return Consumer<MatelasProvider>(
      builder: (context, provider, _) {
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildDimensionField(
              label: 'LARGEUR (CM)',
              value: provider.width,
              onChanged: provider.setWidth,
            ),
            _buildDimensionField(
              label: 'LONGUEUR (CM)',
              value: provider.length,
              onChanged: provider.setLength,
            ),
            _buildQualityDropdown(provider),
            _buildDensityDropdown(provider),
            _buildColorDropdown(provider),
          ],
        );
      },
    );
  }

  Widget _buildDimensionField({
    required String label,
    required double value,
    required ValueChanged<double> onChanged,
  }) {
    return SizedBox(
      width: 150,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade500,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200, width: 2),
            ),
            child: TextField(
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(12),
              ),
              controller: TextEditingController(text: value.toStringAsFixed(0)),
              onChanged: (v) {
                final parsed = double.tryParse(v);
                if (parsed != null) onChanged(parsed);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQualityDropdown(MatelasProvider provider) {
    return SizedBox(
      width: 180,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TYPE',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade500,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200, width: 2),
            ),
            child: DropdownButton<MatelasQuality>(
              value: provider.quality,
              isExpanded: true,
              underline: const SizedBox(),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
              items: MatelasQuality.values.map((q) {
                return DropdownMenuItem<MatelasQuality>(
                  value: q,
                  child: Text(q.displayName),
                );
              }).toList(),
              onChanged: (MatelasQuality? q) {
                if (q != null) provider.setQuality(q);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDensityDropdown(MatelasProvider provider) {
    return SizedBox(
      width: 120,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'DENSITÉ',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade500,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200, width: 2),
            ),
            child: DropdownButton<Density>(
              value: provider.density,
              isExpanded: true,
              underline: const SizedBox(),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
              items: densities.map((d) {
                return DropdownMenuItem<Density>(
                  value: d,
                  child: Text(d.value),
                );
              }).toList(),
              onChanged: (Density? d) {
                if (d != null) provider.setDensity(d);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorDropdown(MatelasProvider provider) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TISSU',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade500,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200, width: 2),
            ),
            child: DropdownButton<MatelasColor>(
              value: provider.color,
              isExpanded: true,
              underline: const SizedBox(),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
              items: MatelasColor.values.map((c) {
                return DropdownMenuItem<MatelasColor>(
                  value: c,
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          color: c.color,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                      ),
                      Text(c.displayName),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (MatelasColor? c) {
                if (c != null) provider.setColor(c);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddButton(BuildContext context) {
    return Consumer<MatelasProvider>(
      builder: (context, provider, _) {
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => _handleAdd(context, provider),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1E293B),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
            ),
            child: const Text(
              'AJOUTER LE MATELAS',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                letterSpacing: 1,
              ),
            ),
          ),
        );
      },
    );
  }

  void _handleAdd(BuildContext context, MatelasProvider provider) {
    final matelas = provider.createMatelas();
    context.read<OrderProvider>().addItem(matelas);
    provider.resetForm();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Matelas ajouté à la commande'),
        backgroundColor: Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
