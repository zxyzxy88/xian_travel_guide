import 'package:flutter/material.dart';

class SouvenirScreen extends StatelessWidget {
  const SouvenirScreen({Key? key}) : super(key: key);

  final List<SouvenirCategory> categories = const [
    SouvenirCategory(
      name: '水果特产',
      icon: '🍇',
      items: [
        SouvenirItem(
          name: '红石榴',
          description: '临潼特产，皮薄汁多，甜度适中，营养丰富',
          price: '¥10-20/斤',
          origin: '临潼区',
        ),
        SouvenirItem(
          name: '猕猴桃',
          description: '周至特产，维C之王，酸甜可口',
          price: '¥8-15/斤',
          origin: '周至县',
        ),
        SouvenirItem(
          name: '陕北红枣',
          description: '皮薄肉厚，甜度极高，补血养颜',
          price: '¥15-30/斤',
          origin: '陕北地区',
        ),
      ],
    ),
    SouvenirCategory(
      name: '美食伴手礼',
      icon: '🎁',
      items: [
        SouvenirItem(
          name: '肉夹馍速食包',
          description: '可以带回家自己做，还原正宗西安味道',
          price: '¥30-50/盒',
          origin: '西安市区',
        ),
      ],
    ),
    SouvenirCategory(
      name: '工艺品',
      icon: '🏺',
      items: [
        SouvenirItem(
          name: '蓝田玉',
          description: '中国四大名玉之一，历史悠久，质地温润',
          price: '¥100-1000+',
          origin: '蓝田县',
        ),
        SouvenirItem(
          name: '仿兵马俑工艺品',
          description: '各种尺寸的纪念品，从钥匙扣到摆件都有',
          price: '¥20-500',
          origin: '临潼区',
        ),
        SouvenirItem(
          name: '西安皮影',
          description: '传统民间艺术，手工制作，收藏价值高',
          price: '¥50-300',
          origin: '西安市区',
        ),
        SouvenirItem(
          name: '秦绣',
          description: '陕西非物质文化遗产，工艺精湛',
          price: '¥200-2000+',
          origin: '西安市',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('特产推荐'),
        backgroundColor: Color(0xFF8B2252),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return _buildCategorySection(categories[index]);
        },
      ),
    );
  }

  Widget _buildCategorySection(SouvenirCategory category) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 12, top: 8),
          child: Row(
            children: [
              Text(
                category.icon,
                style: TextStyle(fontSize: 24),
              ),
              SizedBox(width: 8),
              Text(
                category.name,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF8B2252),
                ),
              ),
            ],
          ),
        ),
        ...category.items.map((item) => _buildSouvenirCard(item)),
        SizedBox(height: 16),
      ],
    );
  }

  Widget _buildSouvenirCard(SouvenirItem item) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    item.name,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  item.price,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8B2252),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              item.description,
              style: TextStyle(fontSize: 13, color: Colors.grey[700], height: 1.4),
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.location_on, size: 14, color: Colors.grey),
                SizedBox(width: 4),
                Text(
                  '产地：${item.origin}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SouvenirCategory {
  final String name;
  final String icon;
  final List<SouvenirItem> items;

  const SouvenirCategory({
    required this.name,
    required this.icon,
    required this.items,
  });
}

class SouvenirItem {
  final String name;
  final String description;
  final String price;
  final String origin;

  const SouvenirItem({
    required this.name,
    required this.description,
    required this.price,
    required this.origin,
  });
}
