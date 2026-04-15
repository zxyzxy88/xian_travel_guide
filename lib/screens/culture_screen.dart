import 'package:flutter/material.dart';
import '../data/data.dart';
import '../models/models.dart';

class CultureScreen extends StatelessWidget {
  const CultureScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('历史文化'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // 简介
          Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '十三朝古都',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  Text(
                    '西安，古称长安、镐京，是中华文明和中华民族重要发祥地之一。历史上先后有13个王朝在此建都，历时1100多年。从西周到唐朝，西安见证了中华文明的辉煌历程。',
                    style: TextStyle(fontSize: 14, height: 1.6),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),

          // 时间线
          Text(
            '建都时间线',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          ...dynastyTimeline.map((d) => _buildTimelineItem(d)),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(DynastyEvent event) {
    String periodStr;
    if (event.startYear < 0) {
      periodStr = '前${-event.startYear}';
      if (event.endYear < 0) {
        periodStr += '-前${-event.endYear}年';
      } else {
        periodStr += '-${event.endYear}年';
      }
    } else {
      periodStr = '${event.startYear}-${event.endYear}年';
    }

    return IntrinsicHeight(
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              periodStr,
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
              textAlign: TextAlign.right,
            ),
          ),
          SizedBox(width: 12),
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: Color(0xFF8B2252),
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                child: Container(
                  width: 2,
                  color: Color(0xFF8B2252).withOpacity(0.3),
                ),
              ),
            ],
          ),
          SizedBox(width: 12),
          Expanded(
            child: Card(
              margin: EdgeInsets.only(bottom: 8),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.dynasty,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF8B2252),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      event.description,
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
