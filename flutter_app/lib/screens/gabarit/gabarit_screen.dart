import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'provider/gabarit_provider.dart';
import '../order/provider/order_provider.dart';
import '../order/model/models.dart';
import '../order/data/order_constants.dart';
import 'widgets/geometric_preview.dart';

/// Gabarit Screen - Main UI for configuring corner/angle foam pieces
/// Equivalent to React GabaritModule.tsx
class GabaritScreen extends StatelessWidget {
  const GabaritScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GabaritProvider(),
      child: const _GabaritScreenContent(),
    );
  }
}

class _GabaritScreenContent extends StatelessWidget {
  const _GabaritScreenContent();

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
          _buildMainContent(context),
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
      child: Row(
        children: [
          const Text(
            'MODULE GABARIT (COINS & ANGLES)',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Color(0xFF1E293B),
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.crop_square, color: Colors.grey.shade400),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Consumer<GabaritProvider>(
      builder: (context, provider, _) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 600;

            if (isWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildFormSection(context, provider)),
                  const SizedBox(width: 32),
                  SizedBox(
                    width: 250,
                    child: GeometricPreview(
                      shapeType: provider.shape,
                      sides: provider.sides,
                    ),
                  ),
                ],
              );
            } else {
              return Column(
                children: [
                  GeometricPreview(
                    shapeType: provider.shape,
                    sides: provider.sides,
                  ),
                  const SizedBox(height: 24),
                  _buildFormSection(context, provider),
                ],
              );
            }
          },
        );
      },
    );
  }

  Widget _buildFormSection(BuildContext context, GabaritProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: _buildShapeDropdown(provider)),
            const SizedBox(width: 16),
            Expanded(child: _buildDensityDropdown(provider)),
          ],
        ),
        const SizedBox(height: 24),
        _buildSidesGrid(provider),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => _handleAdd(context, provider),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade600,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
            ),
            child: const Text(
              'ENREGISTRER LE GABARIT',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShapeDropdown(GabaritProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'FORME',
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
          child: DropdownButton<GabaritShapeType>(
            value: provider.shape,
            isExpanded: true,
            underline: const SizedBox(),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
            items: GabaritShapeType.values.map((shape) {
              return DropdownMenuItem<GabaritShapeType>(
                value: shape,
                child: Text(shape.displayName),
              );
            }).toList(),
            onChanged: (GabaritShapeType? shape) {
              if (shape != null) provider.setShape(shape);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDensityDropdown(GabaritProvider provider) {
    return Column(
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
    );
  }

  Widget _buildSidesGrid(GabaritProvider provider) {
    final sideKeys = ['a', 'b', 'c', 'd', 'e'];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        ...sideKeys.map((key) => _buildSideInput(provider, key)),
        _buildThicknessInput(provider),
      ],
    );
  }

  Widget _buildSideInput(GabaritProvider provider, String key) {
    return SizedBox(
      width: 100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'CÔTÉ ${key.toUpperCase()} (CM)',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade500,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade200, width: 2),
            ),
            child: TextField(
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding:
                    EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              ),
              controller: TextEditingController(
                text: provider.getSide(key).toStringAsFixed(0),
              ),
              onChanged: (v) {
                final parsed = double.tryParse(v);
                if (parsed != null) provider.updateSide(key, parsed);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThicknessInput(GabaritProvider provider) {
    return SizedBox(
      width: 100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'HAUTEUR (CM)',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade500,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade200, width: 2),
            ),
            child: TextField(
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding:
                    EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              ),
              controller: TextEditingController(
                text: provider.thickness.toStringAsFixed(0),
              ),
              onChanged: (v) {
                final parsed = double.tryParse(v);
                if (parsed != null) provider.setThickness(parsed);
              },
            ),
          ),
        ],
      ),
    );
  }

  void _handleAdd(BuildContext context, GabaritProvider provider) {
    final corner = provider.createCorner();
    context.read<OrderProvider>().addItem(corner);
    provider.resetForm();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Gabarit ajouté à la commande'),
        backgroundColor: Colors.purple.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
