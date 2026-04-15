import 'package:flutter/material.dart';

class HotelScreen extends StatelessWidget {
  const HotelScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('酒店推荐'),
        backgroundColor: Color(0xFF8B2252),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildAreaSection(
            '钟楼/城墙区域',
            '方便游览市中心，地铁交通便利',
            [
              HotelInfo(
                name: '西安钟楼饭店',
                price: '¥300-500/晚',
                features: ['地理位置优越', '步行可达钟楼鼓楼', '周边美食众多'],
              ),
              HotelInfo(
                name: '全季酒店(西安钟楼店)',
                price: '¥250-400/晚',
                features: ['连锁品牌', '干净舒适', '性价比高'],
              ),
            ],
          ),
          _buildAreaSection(
            '大雁塔区域',
            '近大唐不夜城，夜景迷人',
            [
              HotelInfo(
                name: '西安威斯汀酒店',
                price: '¥800-1200/晚',
                features: ['五星级酒店', '大唐不夜城旁', '高端奢华体验'],
              ),
              HotelInfo(
                name: '亚朵酒店(大雁塔店)',
                price: '¥300-500/晚',
                features: ['文艺风格', '步行到大雁塔', '服务贴心'],
              ),
            ],
          ),
          _buildAreaSection(
            '回民街/鼓楼区域',
            '美食天堂，体验地道西安味',
            [
              HotelInfo(
                name: '如家酒店(鼓楼店)',
                price: '¥150-250/晚',
                features: ['经济实惠', '紧邻回民街', '美食探索首选'],
              ),
            ],
          ),
          _buildAreaSection(
            '临潼区',
            '近兵马俑、华清池，适合深度游览',
            [
              HotelInfo(
                name: '临潼华清池周边民宿',
                price: '¥100-200/晚',
                features: ['价格亲民', '当地特色', '景区周边'],
              ),
            ],
          ),
          SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildAreaSection(String areaName, String description, List<HotelInfo> hotels) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 12, top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                areaName,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF8B2252),
                ),
              ),
              SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
        ...hotels.map((hotel) => _buildHotelCard(hotel)),
        SizedBox(height: 16),
      ],
    );
  }

  Widget _buildHotelCard(HotelInfo hotel) {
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
                    hotel.name,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  hotel.price,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF8B2252),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: hotel.features.map((feature) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Color(0xFF8B2252).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    feature,
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF8B2252),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class HotelInfo {
  final String name;
  final String price;
  final List<String> features;

  HotelInfo({
    required this.name,
    required this.price,
    required this.features,
  });
}
