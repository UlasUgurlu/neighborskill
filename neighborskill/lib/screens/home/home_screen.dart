import 'package:flutter/material.dart';
import 'package:neighborskill/config/theme.dart';
import 'package:neighborskill/models/skill_model.dart';
import 'package:neighborskill/models/user_model.dart';
import 'package:neighborskill/services/auth_service.dart';
import 'package:neighborskill/widgets/home/category_card.dart';
import 'package:neighborskill/widgets/home/nearby_skill_card.dart';
import 'package:neighborskill/widgets/shared/custom_app_bar.dart';
import 'package:neighborskill/widgets/shared/custom_bottom_navigation.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = '';
  UserModel? _currentUser;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      _currentUser = await authService.getCurrentUserModel();
    } catch (e) {
      print('Kullanıcı bilgileri yüklenemedi: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: CustomAppBar(
        title: 'NeighborSkill',
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Bildirim ekranına git
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadUserData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Kullanıcı karşılama
                      Text(
                        'Merhaba, ${_currentUser?.displayName.split(' ')[0] ?? 'Komşu'}! 👋',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Bugün hangi becerini paylaşmak istersin?',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Arama alanı
                      _buildSearchField(),
                      const SizedBox(height: 24),

                      // Kategoriler
                      const Text(
                        'Kategoriler',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textColor,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildCategoriesSection(),
                      const SizedBox(height: 24),

                      // Yakındaki beceriler
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Yakınındaki Beceriler',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textColor,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              // Tümünü gör - haritaya yönlendirme
                              Navigator.pushNamed(context, '/map');
                            },
                            child: const Text('Tümünü Gör'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildNearbySkillsSection(),
                      const SizedBox(height: 20),

                      // Takas önerileri
                      const Text(
                        'Senin için Takas Önerileri',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textColor,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildSuggestionsSection(),
                    ],
                  ),
                ),
              ),
            ),
      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: 0,
        onTap: (index) {
          // Diğer sayfalara yönlendirme
          switch (index) {
            case 1:
              Navigator.pushNamed(context, '/map');
              break;
            case 2:
              Navigator.pushNamed(context, '/chats');
              break;
            case 3:
              Navigator.pushNamed(context, '/profile');
              break;
          }
        },
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: TextField(
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
        decoration: InputDecoration(
          hintText: 'Beceri veya hizmet ara',
          hintStyle: TextStyle(color: Colors.grey[400]),
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.grey),
                  onPressed: () {
                    setState(() {
                      _searchQuery = '';
                    });
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: SkillModel.categories.length,
        itemBuilder: (context, index) {
          final category = SkillModel.categories[index];
          final icon = SkillModel.categoryIcons[category] ?? '❓';
          final name = SkillModel.categoryNames[category] ?? 'Kategori';
          
          return CategoryCard(
            icon: icon,
            name: name,
            onTap: () {
              // Kategori filtrelemesi yapılabilir
              Navigator.pushNamed(
                context, 
                '/map',
                arguments: {'category': category},
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildNearbySkillsSection() {
    // Gerçek uygulamada, burada Firebase'den yakındaki becerileri fetch edeceksiniz
    // Bu örnekte örnek veriler kullanıyoruz
    final dummyData = [
      {
        'userId': 'user1',
        'userName': 'Ahmet Yılmaz',
        'userPhoto': 'https://randomuser.me/api/portraits/men/32.jpg',
        'skillName': 'Elektrik Tamiri',
        'category': 'teknik',
        'distance': 0.8,
        'rating': 4.7,
      },
      {
        'userId': 'user2',
        'userName': 'Zeynep Kaya',
        'userPhoto': 'https://randomuser.me/api/portraits/women/44.jpg',
        'skillName': 'İngilizce Dersi',
        'category': 'eğitim',
        'distance': 1.2,
        'rating': 4.9,
      },
      {
        'userId': 'user3',
        'userName': 'Murat Demir',
        'userPhoto': 'https://randomuser.me/api/portraits/men/22.jpg',
        'skillName': 'Web Tasarım',
        'category': 'teknik',
        'distance': 1.5,
        'rating': 4.5,
      },
    ];

    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dummyData.length,
        itemBuilder: (context, index) {
          final data = dummyData[index];
          return NearbySkillCard(
            userName: data['userName'].toString(),
            userPhoto: data['userPhoto'].toString(),
            skillName: data['skillName'].toString(),
            category: data['category'].toString(),
            distance: (data['distance'] as double),
            rating: (data['rating'] as double),
            onTap: () {
              // Kullanıcı profiline git
              Navigator.pushNamed(
                context,
                '/profile',
                arguments: data['userId'],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildSuggestionsSection() {
    // Bu kısım, kullanıcının ihtiyaçlarına göre takas önerileri sunabilir
    // Örnek veriler kullanıyoruz
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: _currentUser?.needs.isEmpty == true
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Henüz ihtiyaç belirtmedin',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Profilinde ihtiyaçlarını belirt, sana uygun takas önerileri sunalım.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/edit-profile');
                  },
                  child: const Text('İhtiyaçlarımı Belirle'),
                ),
              ],
            )
          : Column(
              children: [
                // Burada kullanıcının ihtiyaçlarına göre takas önerileri gösterilecek
                ListTile(
                  leading: const CircleAvatar(
                    backgroundImage: NetworkImage('https://randomuser.me/api/portraits/women/33.jpg'),
                  ),
                  title: const Text(
                    'Elif Yıldız',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'İngilizce Öğretimi ↔️ ${_currentUser?.skills.isNotEmpty == true ? _currentUser!.skills.first : "Elektrik Tamiri"}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // Kullanıcı profiline git
                    Navigator.pushNamed(context, '/profile', arguments: 'user4');
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const CircleAvatar(
                    backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/45.jpg'),
                  ),
                  title: const Text(
                    'Serkan Güneş',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Araba Tamiri ↔️ ${_currentUser?.skills.isNotEmpty == true ? _currentUser!.skills.first : "Elektrik Tamiri"}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // Kullanıcı profiline git
                    Navigator.pushNamed(context, '/profile', arguments: 'user5');
                  },
                ),
              ],
            ),
    );
  }
}