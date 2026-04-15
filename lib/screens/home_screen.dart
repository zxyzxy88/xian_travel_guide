import 'package:flutter/material.dart';
import '../data/data.dart';
import '../widgets/attraction_card.dart';
import '../widgets/copyable_text.dart';
import 'attraction_detail_screen.dart';
import 'itinerary_detail_screen.dart';
import 'culture_screen.dart';
import 'transport_screen.dart';
import 'tips_screen.dart';
import 'hotel_screen.dart';
import 'souvenir_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  String _spotFilter = 'all';
  String _foodFilter = 'all';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildHomePage();
      case 1:
        return _buildSpotsPage();
      case 2:
        return _buildFoodPage();
      case 3:
        return _buildItineraryPage();
      case 4:
        return _buildMorePage();
      default:
        return _buildHomePage();
    }
  }

  // 首页
  Widget _buildHomePage() {
    return CustomScrollView(
      slivers: [
        // Hero区域
        SliverAppBar(
          expandedHeight: 280,
          floating: false,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/chengqiang.png',
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '西安',
                        style: TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '十三朝古都 · 丝绸之路起点',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        '从秦兵马俑到大唐不夜城，穿越三千年历史长河',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // 统计数据
        SliverToBoxAdapter(
          child: Container(
            color: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem('13', '王朝古都'),
                _buildStatItem('3100+', '年建城史'),
                _buildStatItem('12', '热门景点'),
                _buildStatItem('8', '特色美食'),
              ],
            ),
          ),
        ),

        // 快捷入口
        SliverToBoxAdapter(
          child: Container(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '快捷入口',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                GridView.count(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisCount: 4,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  children: [
                    _buildQuickItem('🏛️', '景点', () => setState(() => _currentIndex = 1)),
                    _buildQuickItem('🍜', '美食', () => setState(() => _currentIndex = 2)),
                    _buildQuickItem('📋', '行程', () => setState(() => _currentIndex = 3)),
                    _buildQuickItem('📜', '文化', () => _navigateTo(CultureScreen())),
                    _buildQuickItem('🚄', '交通', () => _navigateTo(TransportScreen())),
                    _buildQuickItem('🏨', '住宿', () => _navigateTo(HotelScreen())),
                    _buildQuickItem('💡', '贴士', () => _navigateTo(TipsScreen())),
                  ],
                ),
              ],
            ),
          ),
        ),

        // 热门景点
        SliverToBoxAdapter(
          child: Container(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '热门景点',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _currentIndex = 1),
                      child: Text('查看全部'),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                SizedBox(
                  height: 200,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 160,
                        margin: EdgeInsets.only(right: 12),
                        child: AttractionCard(
                          attraction: attractions[index],
                          onTap: () => _navigateTo(AttractionDetailScreen(
                            attraction: attractions[index],
                          )),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        // 推荐行程
        SliverToBoxAdapter(
          child: Container(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '推荐行程',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                ...itineraries.map((itinerary) => ItineraryCard(
                  itinerary: itinerary,
                  onTap: () => _navigateTo(ItineraryDetailScreen(itinerary: itinerary)),
                )),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 80)),
      ],
    );
  }

  Widget _buildStatItem(String num, String label) {
    return Column(
      children: [
        Text(
          num,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF8B2252),
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 10, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildQuickItem(String icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(icon, style: TextStyle(fontSize: 28)),
          SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ],
      ),
    );
  }

  // 景点页
  Widget _buildSpotsPage() {
    final filteredSpots = _spotFilter == 'all'
        ? attractions
        : attractions.where((a) => a.category == _spotFilter).toList();

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: Text('景点导览'),
          pinned: true,
        ),
        SliverToBoxAdapter(
          child: Container(
            height: 50,
            padding: EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = _spotFilter == cat['id'];
                return Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text('${cat['icon']} ${cat['name']}'),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _spotFilter = cat['id'] as String),
                    selectedColor: Color(0xFF8B2252).withOpacity(0.2),
                    checkmarkColor: Color(0xFF8B2252),
                  ),
                );
              },
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.all(16),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.75,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return AttractionCard(
                  attraction: filteredSpots[index],
                  onTap: () => _navigateTo(AttractionDetailScreen(
                    attraction: filteredSpots[index],
                  )),
                );
              },
              childCount: filteredSpots.length,
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 80)),
      ],
    );
  }

  // 美食页
  Widget _buildFoodPage() {
    final filteredFood = _foodFilter == 'all'
        ? foodItems
        : foodItems.where((f) => f.category == _foodFilter).toList();

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: Text('美食地图'),
          pinned: true,
        ),
        SliverToBoxAdapter(
          child: Container(
            height: 50,
            padding: EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: foodCategories.length,
              itemBuilder: (context, index) {
                final cat = foodCategories[index];
                final isSelected = _foodFilter == cat['id'];
                return Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(cat['name'] as String),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _foodFilter = cat['id'] as String),
                    selectedColor: Color(0xFF8B2252).withOpacity(0.2),
                  ),
                );
              },
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => FoodCard(food: filteredFood[index]),
              childCount: filteredFood.length,
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 80)),
      ],
    );
  }

  // 行程页
  Widget _buildItineraryPage() {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: Text('行程规划'),
          pinned: true,
        ),
        SliverPadding(
          padding: EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => ItineraryCard(
                itinerary: itineraries[index],
                onTap: () => _navigateTo(ItineraryDetailScreen(
                  itinerary: itineraries[index],
                )),
              ),
              childCount: itineraries.length,
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 80)),
      ],
    );
  }

  // 更多页
  Widget _buildMorePage() {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        _buildMenuItem('📜 历史文化', '十三朝古都的辉煌历史', () => _navigateTo(CultureScreen())),
        _buildMenuItem('🚄 交通指南', '机场、高铁、市内交通', () => _navigateTo(TransportScreen())),
        _buildMenuItem('💡 实用贴士', '住宿、天气、注意事项', () => _navigateTo(TipsScreen())),
        _buildMenuItem('🏨 住宿推荐', '各区域酒店推荐', () => _navigateTo(HotelScreen())),
        _buildMenuItem('🛍️ 特产推荐', '伴手礼选购指南', () => _navigateTo(SouvenirScreen())),
      ],
    );
  }

  Widget _buildMenuItem(String title, String subtitle, VoidCallback onTap) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  // 底部导航
  Widget _buildBottomNav() {
    return NavigationBar(
      selectedIndex: _currentIndex,
      onDestinationSelected: (index) => setState(() => _currentIndex = index),
      destinations: [
        NavigationDestination(icon: Icon(Icons.home), label: '首页'),
        NavigationDestination(icon: Icon(Icons.place), label: '景点'),
        NavigationDestination(icon: Icon(Icons.restaurant), label: '美食'),
        NavigationDestination(icon: Icon(Icons.map), label: '行程'),
        NavigationDestination(icon: Icon(Icons.more_horiz), label: '更多'),
      ],
    );
  }

  void _navigateTo(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }
}
