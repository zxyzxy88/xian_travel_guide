import 'package:flutter/material.dart';
import '../data/data.dart';

class TransportScreen extends StatelessWidget {
  const TransportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('交通指南'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // 如何到达
          Text(
            '如何到达西安',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          ...transportInfo['gettingThere']!.map((item) => _buildInfoCard(
            item['type'] as String,
            item['detail'] as String,
            Icons.flight,
          )),
          SizedBox(height: 20),

          // 机场到市区
          Text(
            '机场到市区',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          ...transportInfo['airportToCity']!.map((item) => Card(
            margin: EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: Icon(Icons.directions_transit, color: Color(0xFF8B2252)),
              title: Text(item['method'] as String),
              subtitle: Text('时间: ${item['time']} | 费用: ${item['cost']}'),
            ),
          )),
          SizedBox(height: 20),

          // 市内交通
          Text(
            '市内交通',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          ...transportInfo['localTransport']!.map((item) => _buildInfoCard(
            item['type'] as String,
            item['detail'] as String,
            Icons.directions_bus,
          )),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, String detail, IconData icon) {
    return Card(
      margin: EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Color(0xFF8B2252).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: Color(0xFF8B2252)),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 4),
                  Text(
                    detail,
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
