import 'package:flutter/material.dart';

enum EdgeAIBadgeVariant { defaultVariant, compact, detailed }

class EdgeAIBadge extends StatelessWidget {
  final EdgeAIBadgeVariant variant;
  final bool showPrivacy;
  final bool showSpeed;

  const EdgeAIBadge({
    super.key,
    this.variant = EdgeAIBadgeVariant.defaultVariant,
    this.showPrivacy = false,
    this.showSpeed = false,
  });

  @override
  Widget build(BuildContext context) {
    if (variant == EdgeAIBadgeVariant.compact) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.indigo.shade50, Colors.purple.shade50],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.indigo.shade100),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.memory, size: 12, color: Colors.indigo.shade700),
            const SizedBox(width: 4),
            Text(
              'Edge AI',
              style: TextStyle(fontSize: 12, color: Colors.indigo.shade700),
            ),
          ],
        ),
      );
    }

    if (variant == EdgeAIBadgeVariant.detailed) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.indigo.shade50, Colors.purple.shade50],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.indigo.shade100),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.memory, color: Colors.indigo.shade600),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Personalized for you',
                        style: TextStyle(fontSize: 14, color: Colors.indigo.shade900),
                      ),
                      if (showSpeed) ...[
                        const SizedBox(width: 8),
                        Icon(Icons.bolt, size: 12, color: Colors.green.shade600),
                      ],
                      if (showPrivacy) ...[
                        const SizedBox(width: 4),
                        Icon(Icons.lock, size: 12, color: Colors.green.shade600),
                      ],
                    ],
                  ),
                  Text(
                    'Processed on device',
                    style: TextStyle(fontSize: 12, color: Colors.indigo.shade600),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.indigo.shade50, Colors.purple.shade50],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.indigo.shade100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.memory, size: 14, color: Colors.indigo.shade700),
          const SizedBox(width: 6),
          Text(
            'Personalized for you · Processed on device',
            style: TextStyle(fontSize: 12, color: Colors.indigo.shade700),
          ),
        ],
      ),
    );
  }
}
