import 'package:flutter/material.dart';

/// One event in the timeline.
class TimelineEvent {
  const TimelineEvent({required this.time, required this.text});
  final String time;
  final String text;
}

/// A vertical timeline: a line with dots, each dot has a time and a text.
class TimelineList extends StatelessWidget {
  const TimelineList({
    super.key,
    required this.events,
    this.color = const Color(0xFF1976D2),
  });

  final List<TimelineEvent> events;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < events.length; i++)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Dot on top, line below (hidden for the last event)
                SizedBox(
                  width: 24,
                  child: Column(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        margin: const EdgeInsets.only(top: 4),
                        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                      ),
                      if (i != events.length - 1)
                        Expanded(child: Container(width: 2, color: color.withValues(alpha: 0.3))),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 18, left: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(events[i].time, style: const TextStyle(fontSize: 12, color: Color(0xFF6B7A89))),
                        Text(events[i].text, style: const TextStyle(fontWeight: FontWeight.w600)),
                      ],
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

// Usage:
// TimelineList(events: [TimelineEvent(time: '09:00', text: 'Order placed')])
