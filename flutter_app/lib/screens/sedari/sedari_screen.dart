import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'provider/sedari_provider.dart';
import '../order/provider/order_provider.dart';
import '../order/model/models.dart';
import '../order/data/order_constants.dart';
import 'widgets/piece_chip.dart';
import 'widgets/addon_toggle.dart';

/// Sedari Screen - Main UI for configuring Sedari foam pieces
/// Equivalent to React SedariModule.tsx
class SedariScreen extends StatelessWidget {
  const SedariScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SedariProvider(),
      child: const _SedariScreenContent(),
    );
  }
}

class _SedariScreenContent extends StatefulWidget {
  const _SedariScreenContent();

  @override
  State<_SedariScreenContent> createState() => _SedariScreenContentState();
}

class _SedariScreenContentState extends State<_SedariScreenContent> {
  final _lengthController = TextEditingController();
  final _qtyController = TextEditingController(text: '1');
  final _lengthFocusNode = FocusNode();

  @override
  void dispose() {
    _lengthController.dispose();
    _qtyController.dispose();
    _lengthFocusNode.dispose();
    super.dispose();
  }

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
          _buildSpecsRow(),
          const SizedBox(height: 32),
          _buildPieceInputSection(),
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
        'MODULE SEDARI (SALON MAROCAIN)',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w900,
          color: Color(0xFF1E293B),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSpecsRow() {
    return Consumer<SedariProvider>(
      builder: (context, provider, _) {
        return Wrap(
          spacing: 24,
          runSpacing: 16,
          children: [
            _buildInputField(
              label: 'LARGEUR (CM)',
              value: provider.width,
              onChanged: (v) => provider.setWidth(v),
            ),
            _buildInputField(
              label: 'HAUTEUR (CM)',
              value: provider.thickness,
              onChanged: (v) => provider.setThickness(v),
            ),
            _buildDropdownField(
              label: 'DENSITÉ (D)',
              value: provider.density,
              items: densities,
              onChanged: (d) => provider.setDensity(d),
            ),
            _buildAddOnsSection(provider),
          ],
        );
      },
    );
  }

  Widget _buildInputField({
    required String label,
    required double value,
    required ValueChanged<double> onChanged,
  }) {
    return SizedBox(
      width: 140,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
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
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
              ],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2563EB),
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(12),
              ),
              controller: TextEditingController(text: value.toStringAsFixed(0))
                ..selection = TextSelection.collapsed(
                  offset: value.toStringAsFixed(0).length,
                ),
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

  Widget _buildDropdownField({
    required String label,
    required Density value,
    required List<Density> items,
    required ValueChanged<Density> onChanged,
  }) {
    return SizedBox(
      width: 140,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              color: Colors.grey.shade500,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200, width: 2),
            ),
            child: DropdownButton<Density>(
              value: value,
              isExpanded: true,
              underline: const SizedBox(),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
              items: items.map((d) {
                return DropdownMenuItem<Density>(
                  value: d,
                  child: Center(child: Text(d.value)),
                );
              }).toList(),
              onChanged: (Density? d) {
                if (d != null) onChanged(d);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddOnsSection(SedariProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'OPTIONS (ADD-ONS)',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: Colors.grey.shade500,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: addOns.map((addon) {
            return AddOnToggle(
              addon: addon,
              isSelected: provider.isOptionSelected(addon),
              onTap: () => provider.toggleOption(addon),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPieceInputSection() {
    return Consumer<SedariProvider>(
      builder: (context, provider, _) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.blue.shade100),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'LONGUEUR DE PIÈCE (L)',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.blue.shade300,
                              width: 2,
                            ),
                          ),
                          child: TextField(
                            controller: _lengthController,
                            focusNode: _lengthFocusNode,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                            ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.all(16),
                              hintText: 'e.g. 166',
                              hintStyle: TextStyle(
                                color: Colors.grey.shade400,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            onSubmitted: (_) => _addPiece(provider),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  SizedBox(
                    width: 80,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'QTÉ',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.blue.shade300,
                              width: 2,
                            ),
                          ),
                          child: TextField(
                            controller: _qtyController,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                            ),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.all(16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  SizedBox(
                    height: 76,
                    child: ElevatedButton.icon(
                      onPressed: () => _addPiece(provider),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade600,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 4,
                      ),
                      icon: const Icon(Icons.add, size: 24),
                      label: const Text(
                        'AJOUTER',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              if (provider.hasCurrentPieces) ...[
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.only(top: 20),
                  decoration: BoxDecoration(
                    border:
                        Border(top: BorderSide(color: Colors.blue.shade200)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: provider.currentPieces.map((piece) {
                          return PieceChip(
                            piece: piece,
                            onRemove: () => provider.removePiece(piece.id),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => _confirmGroup(context, provider),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E293B),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 2,
                          ),
                          icon: const Icon(Icons.check, size: 24),
                          label: const Text(
                            'CONFIRMER LE GROUPE SEDARI',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  void _addPiece(SedariProvider provider) {
    provider.setPendingLength(_lengthController.text);
    provider.setPendingQty(_qtyController.text);

    if (provider.addPiece()) {
      _lengthController.clear();
      _lengthFocusNode.requestFocus();
    }
  }

  void _confirmGroup(BuildContext context, SedariProvider provider) {
    final group = provider.createGroup();
    if (group != null) {
      context.read<OrderProvider>().addItem(group);
      provider.clearCurrentPieces();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Groupe Sedari ajouté à la commande'),
          backgroundColor: Colors.green.shade600,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }
}
