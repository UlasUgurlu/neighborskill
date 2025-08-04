import 'package:flutter/material.dart';
import 'package:neighborskill/config/theme.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  
  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Becerilerini Paylaş',
      description: 'Elektrik işlerinden İngilizce öğretimine, herkesin bir yeteneği var. Komşularınla becerilerini paylaş, yeni şeyler öğren.',
      image: 'assets/images/onboarding_1.png',
      color: AppTheme.primaryColor,
      icon: Icons.lightbulb_outline,
    ),
    OnboardingPage(
      title: 'Yakınındaki İnsanları Keşfet',
      description: 'Mahallenizde ihtiyacın olan becerilere sahip komşularını kolayca bul, mesajlaş ve anlaş.',
      image: 'assets/images/onboarding_2.png',
      color: AppTheme.secondaryColor,
      icon: Icons.explore_outlined,
    ),
    OnboardingPage(
      title: 'Güvenle Takas Yap',
      description: 'Güvenli bir platform üzerinden beceri alışverişi yap, paranı değil zamanını kullan.',
      image: 'assets/images/onboarding_3.png',
      color: Color(0xFF4CAF50),
      icon: Icons.security_outlined,
    ),
    OnboardingPage(
      title: 'Mutlu Bir Topluluk Kur',
      description: 'Becerileri paylaşırken yeni dostluklar kur, mahallende mutlu bir topluluk oluştur.',
      image: 'assets/images/onboarding_4.png',
      color: Color(0xFF673AB7),
      icon: Icons.people_alt_outlined,
    ),
  ];

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Son sayfadaysak kayıt ekranına yönlendir
      Navigator.pushReplacementNamed(context, '/register');
    }
  }

  void _skipToEnd() {
    Navigator.pushReplacementNamed(context, '/register');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                itemBuilder: (context, index) {
                  return _buildPage(_pages[index]);
                },
              ),
            ),
            _buildBottomControls(),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // İkon veya resim
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: page.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Icon(
              page.icon,
              size: 100,
              color: page.color,
            ),
          ),
          const SizedBox(height: 40),
          // Başlık
          Text(
            page.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          // Açıklama
          Text(
            page.description,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomControls() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Atlama butonu
          _currentPage < _pages.length - 1
              ? TextButton(
                  onPressed: _skipToEnd,
                  child: const Text(
                    'Atla',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                )
              : const SizedBox(width: 60),
          
          // Sayfa göstergeleri
          Row(
            children: List.generate(
              _pages.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentPage == index
                      ? AppTheme.primaryColor
                      : Colors.grey.shade300,
                ),
              ),
            ),
          ),
          
          // İleri butonu
          ElevatedButton(
            onPressed: _nextPage,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: Text(
              _currentPage == _pages.length - 1 ? 'Başla' : 'İleri',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final String image;
  final Color color;
  final IconData icon;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.image,
    required this.color,
    required this.icon,
  });
}