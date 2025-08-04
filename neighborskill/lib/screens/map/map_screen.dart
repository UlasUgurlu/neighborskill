import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:neighborskill/config/theme.dart';
import 'package:neighborskill/models/skill_model.dart';
import 'package:neighborskill/widgets/map/filter_bottom_sheet.dart';
import 'package:neighborskill/widgets/shared/custom_app_bar.dart';
import 'package:neighborskill/widgets/shared/custom_bottom_navigation.dart';

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;
  Set<Marker> _markers = {};
  
  // İstanbul'un genel konumu
  final LatLng _initialPosition = const LatLng(41.0082, 28.9784);
  
  // Filtre seçenekleri
  String _selectedCategory = '';
  double _selectedDistance = 5.0; // km
  List<String> _selectedAvailability = [];

  @override
  void initState() {
    super.initState();
    _loadMarkers();
  }

  void _loadMarkers() {
    // Gerçek uygulamada Firebase'den becerileri ve kullanıcıları alıp
    // marker'ları oluşturacaksınız. Burada örnek veriler kullanıyoruz
    final dummyUsers = [
      {
        'userId': 'user1',
        'name': 'Ahmet Yılmaz',
        'skills': ['Elektrik Tamiri'],
        'position': const LatLng(41.0122, 28.9760),
        'category': 'teknik',
      },
      {
        'userId': 'user2',
        'name': 'Zeynep Kaya',
        'skills': ['İngilizce Dersi'],
        'position': const LatLng(41.0059, 28.9795),
        'category': 'eğitim',
      },
      {
        'userId': 'user3',
        'name': 'Murat Demir',
        'skills': ['Web Tasarım'],
        'position': const LatLng(41.0082, 28.9840),
        'category': 'teknik',
      },
      {
        'userId': 'user4',
        'name': 'Elif Yıldız',
        'skills': ['Yemek Yapma'],
        'position': const LatLng(41.0102, 28.9730),
        'category': 'mutfak',
      },
    ];

    Set<Marker> markers = {};
    
    for (var user in dummyUsers) {
      // Kategori filtresi uygula
      if (_selectedCategory.isNotEmpty && user['category'] != _selectedCategory) {
        continue;
      }
      
      // Konum bazlı uzaklık filtresi
      // Gerçek uygulamada mesafe hesaplaması yapmalısınız
      
      final marker = Marker(
        markerId: MarkerId(user['userId'] as String),
        position: user['position'] as LatLng,
        infoWindow: InfoWindow(
          title: user['name'] as String,
          snippet: (user['skills'] as List<String>).join(', '),
          onTap: () {
            // Kullanıcı profiline git
            Navigator.pushNamed(
              context,
              '/profile',
              arguments: user['userId'],
            );
          },
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(
          user['category'] == 'eğitim'
              ? BitmapDescriptor.hueAzure
              : user['category'] == 'mutfak'
                  ? BitmapDescriptor.hueOrange
                  : BitmapDescriptor.hueGreen,
        ),
      );
      
      markers.add(marker);
    }
    
    setState(() {
      _markers = markers;
    });
  }

  void _onMapCreated(GoogleMapController controller) {
    setState(() {
      _mapController = controller;
    });
  }

  void _showFilters() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return FilterBottomSheet(
          selectedCategory: _selectedCategory,
          selectedDistance: _selectedDistance,
          selectedAvailability: _selectedAvailability,
          onApplyFilters: (category, distance, availability) {
            setState(() {
              _selectedCategory = category;
              _selectedDistance = distance;
              _selectedAvailability = availability;
            });
            // Filtrelenmiş markerleri yükle
            _loadMarkers();
            Navigator.pop(context);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Beceri Haritası',
        showBackButton: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Arama ekranı
            },
          ),
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.filter_list),
                if (_selectedCategory.isNotEmpty || _selectedAvailability.isNotEmpty)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: AppTheme.secondaryColor,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 8,
                        minHeight: 8,
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: _showFilters,
          ),
        ],
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(
              target: _initialPosition,
              zoom: 13.0,
            ),
            markers: _markers,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            mapToolbarEnabled: false,
            zoomControlsEnabled: false,
            compassEnabled: false,
          ),
          if (_selectedCategory.isNotEmpty)
            Positioned(
              top: 10,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${SkillModel.categoryIcons[_selectedCategory]} ${SkillModel.categoryNames[_selectedCategory]}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedCategory = '';
                          });
                          _loadMarkers();
                        },
                        child: const Icon(
                          Icons.close,
                          size: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'locate',
            backgroundColor: Colors.white,
            mini: true,
            child: const Icon(
              Icons.my_location,
              color: AppTheme.primaryColor,
            ),
            onPressed: () {
              // Kullanıcının konumuna git
              // Gerçek uygulamada konum servisleri kullanacaksınız
            },
          ),
          const SizedBox(height: 16),
          FloatingActionButton(
            heroTag: 'adjust',
            backgroundColor: AppTheme.primaryColor,
            child: const Icon(Icons.tune),
            onPressed: _showFilters,
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNavigation(
        currentIndex: 1,
        onTap: (index) {
          // Diğer sayfalara yönlendirme
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/home');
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
}