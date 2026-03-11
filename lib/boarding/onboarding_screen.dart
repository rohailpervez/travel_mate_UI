import 'package:flutter/material.dart';
import 'package:travel_mate_ui/screens/home_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {

  final PageController _pageController = PageController();
  int _currentPage = 0;

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  final List<OnboardingData> _pages = [
    OnboardingData(
      gradientColors: [Color(0xFF0A1628), Color(0xFF1A3A5C), Color(0xFF2196F3)],
      tag: "Discover",
      title: "Explore Amazing\nDestinations",
      subtitle: "Find breathtaking places around the world — from hidden gems to iconic landmarks.",
      icon: Icons.explore_rounded,
      illustrationIcon: Icons.travel_explore_rounded,
      accentColor: Color(0xFF4FC3F7),
    ),
    OnboardingData(
      gradientColors: [Color(0xFF071A2C), Color(0xFF0D3B5E), Color(0xFF00897B)],
      tag: "Plan",
      title: "Plan Your Perfect\nTrip Easily",
      subtitle: "Build your itinerary, book hotels and flights, all in one place.",
      icon: Icons.map_rounded,
      illustrationIcon: Icons.maps_home_work_rounded,
      accentColor: Color(0xFF4DB6AC),
    ),
    OnboardingData(
      gradientColors: [Color(0xFF0F0C29), Color(0xFF302B63), Color(0xFF6A1B9A)],
      tag: "Experience",
      title: "Travel Smarter,\nLive Better",
      subtitle: "Get personalized recommendations and real-time updates for every adventure.",
      icon: Icons.flight_takeoff_rounded,
      illustrationIcon: Icons.flight_rounded,
      accentColor: Color(0xFFCE93D8),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _fadeController.forward();
    _slideController.forward();
  }

  void _initAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );
    _fadeAnim = CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() => _currentPage = index);
    _fadeController.reset();
    _slideController.reset();
    _fadeController.forward();
    _slideController.forward();
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _navigateToLogin();
    }
  }

  void _navigateToLogin() {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const HomeScreen(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = _pages[_currentPage];

    return Scaffold(
      body: Stack(
        children: [

          // 🎨 Animated background
          AnimatedContainer(
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: data.gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),

          // ✨ Dot pattern
          Positioned.fill(
            child: CustomPaint(painter: _DotPatternPainter()),
          ),

          // 🔵 Top orb
          Positioned(
            top: -80,
            right: -60,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    data.accentColor.withValues(alpha: 0.25),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // 🔵 Bottom orb
          Positioned(
            bottom: -60,
            left: -60,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    data.accentColor.withValues(alpha: 0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // 📱 PageView
          PageView.builder(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemCount: _pages.length,
            itemBuilder: (context, index) => _buildPage(_pages[index]),
          ),

          // Skip button
          Positioned(
            top: 55,
            right: 24,
            child: SafeArea(
              child: GestureDetector(
                onTap: _navigateToLogin,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                  ),
                  child: const Text(
                    "Skip",
                    style: TextStyle(
                      fontFamily: "Raleway",
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ⬇️ Bottom controls
          Positioned(
            bottom: 40,
            left: 30,
            right: 30,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                // Dot indicators
                Row(
                  children: List.generate(
                    _pages.length,
                        (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeInOut,
                      margin: const EdgeInsets.only(right: 8),
                      width: _currentPage == index ? 28 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? data.accentColor
                            : Colors.white.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),

                // ✅ Next / Get Started button — ClipRRect overflow fix
                GestureDetector(
                  onTap: _nextPage,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    width: _currentPage == _pages.length - 1 ? 150 : 58,
                    height: 58,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: LinearGradient(
                        colors: [
                          data.accentColor.withValues(alpha: 0.85),
                          data.accentColor,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: data.accentColor.withValues(alpha: 0.45),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: Center(
                        child: _currentPage == _pages.length - 1
                            ? const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Start",
                              style: TextStyle(
                                fontFamily: "Poppins",
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(Icons.arrow_forward_rounded,
                                color: Colors.white, size: 18),
                          ],
                        )
                            : const Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(OnboardingData data) {
    final size = MediaQuery.of(context).size;
    final availableHeight = size.height
        - MediaQuery.of(context).padding.top
        - MediaQuery.of(context).padding.bottom;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: SizedBox(
          height: availableHeight,
          // ✅ Column overflow fix — SingleChildScrollView wrap
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: availableHeight),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  const SizedBox(height: 50),

                  // ✅ Icon illustration — no image assets needed
                  FadeTransition(
                    opacity: _fadeAnim,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      width: size.width * 0.72,
                      height: size.height * 0.30,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.white.withValues(alpha: 0.05),
                        border: Border.all(
                          color: data.accentColor.withValues(alpha: 0.3),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: data.accentColor.withValues(alpha: 0.2),
                            blurRadius: 35,
                            spreadRadius: 5,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            data.illustrationIcon,
                            size: 85,
                            color: data.accentColor,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            data.tag.toUpperCase(),
                            style: TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: data.accentColor.withValues(alpha: 0.7),
                              letterSpacing: 3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Tag pill
                  SlideTransition(
                    position: _slideAnim,
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: data.accentColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: data.accentColor.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(data.icon, color: data.accentColor, size: 13),
                            const SizedBox(width: 6),
                            Text(
                              data.tag,
                              style: TextStyle(
                                fontFamily: "Poppins",
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: data.accentColor,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Title
                  SlideTransition(
                    position: _slideAnim,
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: Text(
                        data.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Subtitle
                  SlideTransition(
                    position: _slideAnim,
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: Text(
                        data.subtitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: "Raleway",
                          fontSize: 14,
                          color: Colors.white.withValues(alpha: 0.6),
                          height: 1.6,
                        ),
                      ),
                    ),
                  ),

                  // Space for bottom controls
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// 📦 Data Model
class OnboardingData {
  final List<Color> gradientColors;
  final String tag;
  final String title;
  final String subtitle;
  final IconData icon;
  final IconData illustrationIcon;
  final Color accentColor;

  const OnboardingData({
    required this.gradientColors,
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.illustrationIcon,
    required this.accentColor,
  });
}

// 🎨 Dot pattern painter
class _DotPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.03)
      ..style = PaintingStyle.fill;
    const spacing = 28.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.5, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}