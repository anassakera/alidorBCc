import 'package:flutter/material.dart';
import '../../order/model/models.dart';

/// Geometric Preview Widget - SVG-like preview of the gabarit shape
class GeometricPreview extends StatelessWidget {
  final GabaritShapeType shapeType;
  final Map<String, double> sides;

  const GeometricPreview({
    super.key,
    required this.shapeType,
    required this.sides,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200, width: 3),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(
              'APERÇU SCHÉMATIQUE',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade400,
                letterSpacing: 1,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: CustomPaint(
                size: const Size(160, 160),
                painter: _ShapePainter(
                  shapeType: shapeType,
                  sides: sides,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom painter for drawing the shape preview
class _ShapePainter extends CustomPainter {
  final GabaritShapeType shapeType;
  final Map<String, double> sides;

  _ShapePainter({
    required this.shapeType,
    required this.sides,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue.shade600.withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = Colors.blue.shade600
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    if (shapeType == GabaritShapeType.lShape) {
      _drawLShape(canvas, size, paint, strokePaint, textPainter);
    } else {
      _drawPentagon(canvas, size, paint, strokePaint, textPainter);
    }
  }

  void _drawLShape(
      Canvas canvas, Size size, Paint fill, Paint stroke, TextPainter tp) {
    final path = Path()
      ..moveTo(size.width * 0.1, size.height * 0.1)
      ..lineTo(size.width * 0.9, size.height * 0.1)
      ..lineTo(size.width * 0.9, size.height * 0.5)
      ..lineTo(size.width * 0.5, size.height * 0.5)
      ..lineTo(size.width * 0.5, size.height * 0.9)
      ..lineTo(size.width * 0.1, size.height * 0.9)
      ..close();

    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);

    _drawLabel(canvas, tp, 'A (${sides['a']?.toStringAsFixed(0) ?? '70'})',
        Offset(size.width * 0.5, size.height * 0.02));
    _drawLabel(canvas, tp, 'B (${sides['b']?.toStringAsFixed(0) ?? '70'})',
        Offset(size.width * 0.92, size.height * 0.3));
    _drawLabel(canvas, tp, 'C (${sides['c']?.toStringAsFixed(0) ?? '35'})',
        Offset(size.width * 0.7, size.height * 0.45));
    _drawLabel(canvas, tp, 'D (${sides['d']?.toStringAsFixed(0) ?? '35'})',
        Offset(size.width * 0.52, size.height * 0.7));
  }

  void _drawPentagon(
      Canvas canvas, Size size, Paint fill, Paint stroke, TextPainter tp) {
    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.2)
      ..lineTo(size.width * 0.8, size.height * 0.2)
      ..lineTo(size.width * 0.8, size.height * 0.6)
      ..lineTo(size.width * 0.5, size.height * 0.8)
      ..lineTo(size.width * 0.2, size.height * 0.8)
      ..close();

    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);

    _drawLabel(canvas, tp, 'Top', Offset(size.width * 0.5, size.height * 0.12));
  }

  void _drawLabel(Canvas canvas, TextPainter tp, String text, Offset position) {
    tp.text = TextSpan(
      text: text,
      style: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Colors.grey.shade600,
      ),
    );
    tp.layout();
    tp.paint(canvas, Offset(position.dx - tp.width / 2, position.dy));
  }

  @override
  bool shouldRepaint(covariant _ShapePainter oldDelegate) {
    return shapeType != oldDelegate.shapeType || sides != oldDelegate.sides;
  }
}
