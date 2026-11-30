import 'package:flutter/material.dart';

/// A horizontal step tracker: done steps get a check, one step is current.
class StepIndicator extends StatelessWidget {
  const StepIndicator({
    super.key,
    this.steps = const ['Cart', 'Address', 'Payment', 'Done'],
    this.currentStep = 2,
  });

  final List<String> steps;

  /// Zero-based index of the current step.
  final int currentStep;

  static const _blue = Color(0xFF1976D2);
  static const _field = Color(0xFFECEFF3);

  Widget _circle(int i) {
    final done = i < currentStep;
    final current = i == currentStep;
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? _blue : (current ? Colors.white : _field),
        border: current ? Border.all(color: _blue, width: 2) : null,
      ),
      child: done
          ? const Icon(Icons.check, size: 18, color: Colors.white)
          : Text(
              '${i + 1}',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: current ? _blue : const Color(0xFF6B7A89),
              ),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < steps.length; i++) ...[
          SizedBox(
            width: 64,
            child: Column(
              children: [
                _circle(i),
                const SizedBox(height: 6),
                Text(
                  steps[i],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: i == currentStep ? FontWeight.w700 : FontWeight.w500,
                    color: i <= currentStep ? const Color(0xFF1B2733) : const Color(0xFF6B7A89),
                  ),
                ),
              ],
            ),
          ),
          // Connector line between two steps.
          if (i < steps.length - 1)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 15),
                child: Container(height: 2, color: i < currentStep ? _blue : _field),
              ),
            ),
        ],
      ],
    );
  }
}

// Usage:
// StepIndicator(currentStep: 2)
