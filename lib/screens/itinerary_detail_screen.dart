import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/models.dart';

class ItineraryDetailScreen extends StatelessWidget {
  final Itinerary itinerary;

  const ItineraryDetailScreen({
    Key? key,
    required this.itinerary,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(itinerary.title),
        actions: [
          IconButton(
            icon: Icon(Icons.copy_all),
            tooltip: '复制全部行程',
            onPressed: () {
              final text = _buildFullItineraryText();
              Clipboard.setData(ClipboardData(text: text));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text('已复制全部行程'),
                    ],
                  ),
                  duration: Duration(seconds: 2),
                  backgroundColor: Color(0xFF8B2252),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: itinerary.days.length,
        itemBuilder: (context, index) {
          final day = itinerary.days[index];
          return _buildDayCard(day, index + 1, context);
        },
      ),
    );
  }

  String _buildFullItineraryText() {
    final lines = [itinerary.title, itinerary.description, ''];
    for (int i = 0; i < itinerary.days.length; i++) {
      final day = itinerary.days[i];
      lines.add('第${i + 1}天 ${day.title}');
      lines.add('  上午 ${day.morning.time} ${day.morning.activity} (${day.morning.spot})');
      lines.add('  下午 ${day.afternoon.time} ${day.afternoon.activity} (${day.afternoon.spot})');
      lines.add('  晚上 ${day.evening.time} ${day.evening.activity} (${day.evening.spot})');
      lines.add('');
    }
    return lines.join('\n');
  }

  Widget _buildDayCard(ItineraryDay day, int dayNum, BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Color(0xFF8B2252),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '第$dayNum天',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 12),
            GestureDetector(
              onLongPress: () {
                Clipboard.setData(ClipboardData(text: '第$dayNum天 ${day.title}'));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.white, size: 20),
                        SizedBox(width: 8),
                        Text('已复制'),
                      ],
                    ),
                    duration: Duration(seconds: 2),
                    backgroundColor: Color(0xFF8B2252),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Text(
                day.title,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 16),

            // 上午
            _buildTimeSlot(context, '🌅 上午', day.morning.time, day.morning.activity, day.morning.spot, Colors.orange.shade50),
            SizedBox(height: 12),

            // 下午
            _buildTimeSlot(context, '☀️ 下午', day.afternoon.time, day.afternoon.activity, day.afternoon.spot, Colors.blue.shade50),
            SizedBox(height: 12),

            // 晚上
            _buildTimeSlot(context, '🌙 晚上', day.evening.time, day.evening.activity, day.evening.spot, Colors.purple.shade50),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeSlot(BuildContext context, String period, String time, String activity, String spot, Color bgColor) {
    final copyText = '$period $time $activity ($spot)';
    return GestureDetector(
      onLongPress: () {
        Clipboard.setData(ClipboardData(text: copyText));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('已复制'),
              ],
            ),
            duration: Duration(seconds: 2),
            backgroundColor: Color(0xFF8B2252),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  period,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                Text(
                  time,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
            SizedBox(height: 6),
            Text(activity, style: TextStyle(fontSize: 13)),
            SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.place, size: 14, color: Colors.grey),
                SizedBox(width: 4),
                Text(
                  spot,
                  style: TextStyle(fontSize: 12, color: Color(0xFF8B2252)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
