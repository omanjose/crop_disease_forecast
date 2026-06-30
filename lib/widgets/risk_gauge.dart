import 'package:flutter/material.dart';
import 'dart:math' as math;

class RiskGauge extends StatelessWidget {
  final double riskScore; // 0.0 to 1.0

  const RiskGauge({
    Key? key,
    required this.riskScore,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: CustomPaint(
        painter: _RiskGaugePainter(riskScore: riskScore),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${(riskScore * 100).toInt()}%',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: _getRiskColor(riskScore),
                ),
              ),
              Text(
                _getRiskLabel(riskScore),
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getRiskColor(double risk) {
    if (risk < 0.3) return const Color(0xFF10B981);
    if (risk < 0.5) return const Color(0xFFF59E0B);
    if (risk < 0.7) return const Color(0xFFF97316);
    return const Color(0xFFEF4444);
  }

  String _getRiskLabel(double risk) {
    if (risk < 0.3) return 'Low Risk';
    if (risk < 0.5) return 'Moderate Risk';
    if (risk < 0.7) return 'High Risk';
    return 'Critical Risk';
  }
}

class _RiskGaugePainter extends CustomPainter {
  final double riskScore;

  _RiskGaugePainter({required this.riskScore});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 20;

    // Draw background arc
    final backgroundPaint = Paint()
      ..color = Colors.grey[200]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi,
      math.pi,
      false,
      backgroundPaint,
    );

    // Draw risk arc with gradient
    final riskPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          const Color(0xFF10B981),
          const Color(0xFFF59E0B),
          const Color(0xFFF97316),
          const Color(0xFFEF4444),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi,
      math.pi * riskScore,
      false,
      riskPaint,
    );

    // Draw indicator needle
    final needleAngle = math.pi + (math.pi * riskScore);
    final needleEnd = Offset(
      center.dx + radius * math.cos(needleAngle),
      center.dy + radius * math.sin(needleAngle),
    );

    final needlePaint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(center, needleEnd, needlePaint);

    // Draw center dot
    final dotPaint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, 8, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}