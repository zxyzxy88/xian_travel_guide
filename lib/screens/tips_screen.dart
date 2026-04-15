import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TipsScreen extends StatelessWidget {
  const TipsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('实用贴士'),
        actions: [
          IconButton(
            icon: Icon(Icons.copy_all),
            tooltip: '复制全部贴士',
            onPressed: () {
              final allTips = '西安旅游实用贴士\n\n'
                  '住宿推荐\n  钟楼附近：交通便利，步行可达回民街、城墙\n  大雁塔附近：靠近大唐不夜城，夜景优美\n  小寨附近：购物便利，靠近陕西历史博物馆\n  临潼区：方便游览兵马俑、华清宫\n\n'
                  '最佳旅游时间\n  3-5月：春季气候宜人，百花盛开\n  9-11月：秋季天高气爽，最适合游览\n  暑假：人多但可看长恨歌演出\n  冬季：较冷但可泡温泉，游客少\n\n'
                  '实用贴士\n  陕西历史博物馆需提前1-7天官网预约\n  兵马俑建议早上开馆就到，避开人流\n  城墙骑行租自行车约¥45/2小时\n  回民街主街价格偏高，推荐深入小巷\n  大唐不夜城建议傍晚6点后前往\n  华山一日游建议西峰上北峰下\n\n'
                  '特产推荐\n  兵马俑纪念品：博物馆官方商店\n  柿饼、石榴：临潼特产\n  腊牛羊肉：回民街老字号\n  碑林拓片：书法爱好者必买\n  汉服：大唐不夜城多家体验店\n\n'
                  '注意事项\n  陕历博周一闭馆，注意安排时间\n  华山天气多变，建议带件外套\n  回民街部分店铺不支持支付宝\n  高峰期景点人多，耐心排队';
              Clipboard.setData(ClipboardData(text: allTips));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text('已复制全部贴士'),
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
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildSection(context, '🏨 住宿推荐', [
            '钟楼附近：交通便利，步行可达回民街、城墙',
            '大雁塔附近：靠近大唐不夜城，夜景优美',
            '小寨附近：购物便利，靠近陕西历史博物馆',
            '临潼区：方便游览兵马俑、华清宫',
          ]),
          SizedBox(height: 16),
          _buildSection(context, '🌤️ 最佳旅游时间', [
            '3-5月：春季气候宜人，百花盛开',
            '9-11月：秋季天高气爽，最适合游览',
            '暑假：人多但可看长恨歌演出',
            '冬季：较冷但可泡温泉，游客少',
          ]),
          SizedBox(height: 16),
          _buildSection(context, '💡 实用贴士', [
            '陕西历史博物馆需提前1-7天官网预约',
            '兵马俑建议早上开馆就到，避开人流',
            '城墙骑行租自行车约¥45/2小时',
            '回民街主街价格偏高，推荐深入小巷',
            '大唐不夜城建议傍晚6点后前往',
            '华山一日游建议西峰上北峰下',
          ]),
          SizedBox(height: 16),
          _buildSection(context, '🛍️ 特产推荐', [
            '兵马俑纪念品：博物馆官方商店',
            '柿饼、石榴：临潼特产',
            '腊牛羊肉：回民街老字号',
            '碑林拓片：书法爱好者必买',
            '汉服：大唐不夜城多家体验店',
          ]),
          SizedBox(height: 16),
          _buildSection(context, '⚠️ 注意事项', [
            '陕历博周一闭馆，注意安排时间',
            '华山天气多变，建议带件外套',
            '回民街部分店铺不支持支付宝',
            '高峰期景点人多，耐心排队',
          ]),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text(
              '💡 长按任意文字即可复制',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<String> items) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: items.join('\n')));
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
                  child: Icon(Icons.copy, size: 18, color: Color(0xFF8B2252)),
                ),
              ],
            ),
            SizedBox(height: 12),
            ...items.map((item) => GestureDetector(
              onLongPress: () {
                Clipboard.setData(ClipboardData(text: item));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.white, size: 20),
                        SizedBox(width: 8),
                        Expanded(child: Text('已复制', maxLines: 2, overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                    duration: Duration(seconds: 2),
                    backgroundColor: Color(0xFF8B2252),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: TextStyle(fontSize: 14)),
                    Expanded(child: Text(item, style: TextStyle(fontSize: 14))),
                  ],
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
