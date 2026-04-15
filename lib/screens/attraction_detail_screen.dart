import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/models.dart';
import '../widgets/copyable_text.dart';

class AttractionDetailScreen extends StatelessWidget {
  final Attraction attraction;

  const AttractionDetailScreen({
    Key? key,
    required this.attraction,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                attraction.image,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.grey[300],
                  child: Icon(Icons.image, size: 60, color: Colors.grey),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 标题和评分 + 复制按钮
                  Row(
                    children: [
                      Expanded(
                        child: CopyableText(
                          attraction.name,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          copyLabel: '已复制景点名称',
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade50,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 18),
                            SizedBox(width: 4),
                            Text(
                              attraction.rating.toString(),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.amber.shade800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),

                  // 信息卡片
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          CopyableInfoRow(icon: Icons.confirmation_number, label: '门票', value: attraction.ticketPrice),
                          Divider(),
                          CopyableInfoRow(icon: Icons.access_time, label: '开放时间', value: attraction.openHours),
                          Divider(),
                          CopyableInfoRow(icon: Icons.location_on, label: '地址', value: attraction.address),
                          Divider(),
                          CopyableInfoRow(icon: Icons.timer, label: '建议时长', value: attraction.duration),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  // 简介
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '简介',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      CopyAllButton(title: '简介', items: [attraction.description]),
                    ],
                  ),
                  SizedBox(height: 8),
                  CopyableText(
                    attraction.description,
                    style: TextStyle(fontSize: 14, height: 1.6, color: Colors.grey[700]),
                  ),
                  SizedBox(height: 20),

                  // 亮点
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '游览亮点',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      CopyAllButton(title: '亮点', items: attraction.highlights),
                    ],
                  ),
                  SizedBox(height: 8),
                  ...attraction.highlights.map((h) => CopyableListItem(text: h)),
                  SizedBox(height: 20),

                  // 贴士
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.lightbulb, color: Colors.blue),
                                SizedBox(width: 8),
                                Text(
                                  '游览贴士',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue.shade800,
                                  ),
                                ),
                              ],
                            ),
                            CopyAllButton(title: '贴士', items: attraction.tips),
                          ],
                        ),
                        SizedBox(height: 12),
                        ...attraction.tips.map((t) => Padding(
                          padding: EdgeInsets.only(bottom: 6),
                          child: GestureDetector(
                            onLongPress: () {
                              Clipboard.setData(ClipboardData(text: t));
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
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('• ', style: TextStyle(color: Colors.blue)),
                                Expanded(
                                  child: Text(
                                    t,
                                    style: TextStyle(fontSize: 13, color: Colors.blue.shade700),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  // 复制全部攻略
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        final allText = [
                          attraction.name,
                          '${attraction.rating}分',
                          '门票：${attraction.ticketPrice}',
                          '开放时间：${attraction.openHours}',
                          '地址：${attraction.address}',
                          '建议时长：${attraction.duration}',
                          '',
                          attraction.description,
                          '',
                          '游览亮点：',
                          ...attraction.highlights.map((h) => '  $h'),
                          '',
                          '游览贴士：',
                          ...attraction.tips.map((t) => '  $t'),
                        ].join('\n');
                        Clipboard.setData(ClipboardData(text: allText));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Row(
                              children: [
                                Icon(Icons.check_circle, color: Colors.white, size: 20),
                                SizedBox(width: 8),
                                Text('已复制全部攻略信息'),
                              ],
                            ),
                            duration: Duration(seconds: 2),
                            backgroundColor: Color(0xFF8B2252),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      icon: Icon(Icons.copy_all),
                      label: Text('复制全部攻略'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Color(0xFF8B2252),
                        side: BorderSide(color: Color(0xFF8B2252)),
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
