import 'package:business_to_business_flutter/screens/login_screen/login_screen.dart';
import 'package:flutter/material.dart';
void main() {
  runApp(const ProductSphereApp());
}

class ProductSphereApp extends StatelessWidget {
  const ProductSphereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Sphere',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'SF Pro Display',
        scaffoldBackgroundColor: const Color(0xFFF5F5F7),
      ),
      home: const OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  final List<OnboardingData> _pages = [
    OnboardingData(
      title: 'Your Business,\nFully Connected',
      subtitle:
          "Manage modules, track growth, and unify your workflow with Product Sphere's integrated management suite.",
      features: [
        FeatureItem(icon: Icons.layers_rounded, label: 'Modular'),
        FeatureItem(icon: Icons.bar_chart_rounded, label: 'Analytics'),
      ],
    ),
    OnboardingData(
      title: 'Real-Time\nInsights',
      subtitle:
          'Stay on top of your business with live dashboards and intelligent reporting tools.',
      features: [
        FeatureItem(icon: Icons.trending_up_rounded, label: 'Growth'),
        FeatureItem(icon: Icons.notifications_rounded, label: 'Alerts'),
      ],
    ),
    OnboardingData(
      title: 'Seamless\nTeamwork',
      subtitle:
          'Collaborate with your team in one unified platform, no matter where you are.',
      features: [
        FeatureItem(icon: Icons.group_rounded, label: 'Teams'),
        FeatureItem(icon: Icons.cloud_done_rounded, label: 'Sync'),
      ],
    ),
    OnboardingData(
      title: 'Scale With\nConfidence',
      subtitle:
          'Designed to grow with your business — from startup to enterprise.',
      features: [
        FeatureItem(icon: Icons.rocket_launch_rounded, label: 'Scalable'),
        FeatureItem(icon: Icons.lock_rounded, label: 'Secure'),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _nextPage() {
  if (_currentPage < _pages.length - 1) {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  } else {
    // 👉 YAHAN LOGIN PAGE PAR JANA HAI
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SafeArea(
        child: Column(
          children: [
            // ── Top Navigation Bar ──
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Logo + Title
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFF1DB88E), Color(0xFF0D9E72)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF1DB88E).withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.language_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'Product Sphere',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0D0D0D),
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                  // Help icon
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFE8E8ED),
                    ),
                    child: const Icon(
                      Icons.help_outline_rounded,
                      color: Color(0xFF6E6E80),
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),

            // ── PageView Content ──
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                  _animController.reset();
                  _animController.forward();
                },
                itemBuilder: (context, index) {
                  return _buildPage(_pages[index]);
                },
              ),
            ),

            // ── Bottom Section ──
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                children: [
                  // Page indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: List.generate(
                      _pages.length,
                      (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        margin: const EdgeInsets.only(right: 6),
                        width: i == _currentPage ? 28 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: i == _currentPage
                              ? const Color(0xFF1DB88E)
                              : const Color(0xFFD1D1D8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Get Started button
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1DB88E),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ).copyWith(
                        overlayColor: WidgetStateProperty.all(
                          Colors.white.withOpacity(0.1),
                        ),
                        elevation: WidgetStateProperty.resolveWith((states) {
                          if (states.contains(WidgetState.pressed)) return 2;
                          return 0;
                        }),
                      ),
                      child: Text(
                        _currentPage < _pages.length - 1
                            ? 'Next'
                            : 'Get Started',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingData data) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Hero Image Card ──
              Container(
                width: double.infinity,
                height: 240,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0D6B50), Color(0xFF1DB88E)],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1DB88E).withOpacity(0.25),
                      blurRadius: 30,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Outer glow circle
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.08),
                          width: 1,
                        ),
                      ),
                    ),
                    Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.12),
                          width: 1,
                        ),
                      ),
                    ),
                    // Main sphere globe icon
                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.08),
                        border: Border.all(
                          color: const Color(0xFF4EEEC8).withOpacity(0.5),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF4EEEC8).withOpacity(0.3),
                            blurRadius: 40,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.language_rounded,
                        color: Color(0xFF4EEEC8),
                        size: 52,
                      ),
                    ),
                    // Floating dots
                    ..._buildFloatingDots(),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ── Title ──
              Text(
                data.title,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0D0D0D),
                  height: 1.15,
                  letterSpacing: -1.0,
                ),
              ),

              const SizedBox(height: 14),

              // ── Subtitle ──
              Text(
                data.subtitle,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF6E74A3),
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 28),

              // ── Feature Cards ──
              Row(
                children: data.features
                    .map((f) => Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: f == data.features.first ? 12 : 0,
                            ),
                            child: _FeatureCard(item: f),
                          ),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildFloatingDots() {
    final dots = [
      const Offset(-70, -60),
      const Offset(75, -50),
      const Offset(-80, 30),
      const Offset(70, 55),
      const Offset(0, -85),
      const Offset(-30, 75),
    ];

    return dots.map((offset) {
      return Positioned(
        left: 110 + offset.dx,
        top: 90 + offset.dy,
        child: Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFF4EEEC8).withOpacity(0.7),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF4EEEC8).withOpacity(0.5),
                blurRadius: 6,
              ),
            ],
          ),
        ),
      );
    }).toList();
  }
}

class _FeatureCard extends StatelessWidget {
  final FeatureItem item;
  const _FeatureCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: const Color(0xFFEEEEF2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F8F3),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              item.icon,
              color: const Color(0xFF1DB88E),
              size: 22,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            item.label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0D0D0D),
              letterSpacing: -0.2,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Data Models ──

class OnboardingData {
  final String title;
  final String subtitle;
  final List<FeatureItem> features;

  OnboardingData({
    required this.title,
    required this.subtitle,
    required this.features,
  });
}

class FeatureItem {
  final IconData icon;
  final String label;

  FeatureItem({required this.icon, required this.label});
}