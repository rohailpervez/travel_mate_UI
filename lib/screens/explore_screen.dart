import 'package:flutter/material.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen>
    with TickerProviderStateMixin {

  late AnimationController _fadeController;
  late Animation<double> _fadeAnim;

  final TextEditingController _searchController = TextEditingController();
  int _selectedCategory = 0;
  String _searchQuery = '';

  final List<String> _categories = [
    "All", "Beaches", "Mountains", "Cities", "Adventure", "Culture"
  ];

  final List<DestinationModel> _destinations = [
    DestinationModel(
      name: "Maldives",
      country: "Indian Ocean",
      price: "\$699",
      rating: 4.9,
      reviews: 2340,
      tag: "Beach",
      icon: Icons.beach_access_rounded,
      gradientColors: [Color(0xFF0077B6), Color(0xFF00B4D8)],
      accentColor: Color(0xFF90E0EF),
      duration: "5N/6D",
      isFavorite: true,
    ),
    DestinationModel(
      name: "Swiss Alps",
      country: "Switzerland",
      price: "\$899",
      rating: 4.8,
      reviews: 1870,
      tag: "Mountain",
      icon: Icons.terrain_rounded,
      gradientColors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
      accentColor: Color(0xFFE0E0E0),
      duration: "6N/7D",
      isFavorite: false,
    ),
    DestinationModel(
      name: "Paris",
      country: "France",
      price: "\$599",
      rating: 4.7,
      reviews: 3200,
      tag: "City",
      icon: Icons.location_city_rounded,
      gradientColors: [Color(0xFF2D1B69), Color(0xFF11998E)],
      accentColor: Color(0xFFFFD700),
      duration: "4N/5D",
      isFavorite: true,
    ),
    DestinationModel(
      name: "Bali",
      country: "Indonesia",
      price: "\$499",
      rating: 4.9,
      reviews: 4100,
      tag: "Beach",
      icon: Icons.waves_rounded,
      gradientColors: [Color(0xFF134E5E), Color(0xFF71B280)],
      accentColor: Color(0xFF80CBC4),
      duration: "7N/8D",
      isFavorite: false,
    ),
    DestinationModel(
      name: "Santorini",
      country: "Greece",
      price: "\$749",
      rating: 4.8,
      reviews: 1650,
      tag: "Beach",
      icon: Icons.wb_sunny_rounded,
      gradientColors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
      accentColor: Color(0xFFFFCC80),
      duration: "5N/6D",
      isFavorite: true,
    ),
    DestinationModel(
      name: "Machu Picchu",
      country: "Peru",
      price: "\$999",
      rating: 4.9,
      reviews: 980,
      tag: "Adventure",
      icon: Icons.landscape_rounded,
      gradientColors: [Color(0xFF1B4332), Color(0xFF40916C)],
      accentColor: Color(0xFFA8D5A2),
      duration: "8N/9D",
      isFavorite: false,
    ),
    DestinationModel(
      name: "Tokyo",
      country: "Japan",
      price: "\$799",
      rating: 4.8,
      reviews: 2900,
      tag: "City",
      icon: Icons.temple_buddhist_rounded,
      gradientColors: [Color(0xFF2D1B69), Color(0xFFE91E63)],
      accentColor: Color(0xFFF48FB1),
      duration: "6N/7D",
      isFavorite: true,
    ),
    DestinationModel(
      name: "Sahara Desert",
      country: "Morocco",
      price: "\$549",
      rating: 4.7,
      reviews: 760,
      tag: "Adventure",
      icon: Icons.wb_cloudy_rounded,
      gradientColors: [Color(0xFF7F5A00), Color(0xFFA27B00)],
      accentColor: Color(0xFFFFE082),
      duration: "4N/5D",
      isFavorite: false,
    ),
  ];

  List<DestinationModel> get _filteredDestinations {
    return _destinations.where((d) {
      final matchCategory = _selectedCategory == 0 ||
          d.tag == _categories[_selectedCategory];
      final matchSearch = _searchQuery.isEmpty ||
          d.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          d.country.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchCategory && matchSearch;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );
    _fadeAnim = CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0A1628), Color(0xFF0D2137), Color(0xFF0F3460)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnim,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ========== TOP BAR ==========
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // ✅ Back Button add karo
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.08),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.15),
                            ),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white70,
                            size: 18,
                          ),
                        ),
                      ),

                      // Title — Center mein
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            "Discover",
                            style: TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "Find your next adventure",
                            style: TextStyle(
                              fontFamily: "Raleway",
                              fontSize: 13,
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                          ),
                        ],
                      ),
                      // Filter button — same as before
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.08),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.15),
                          ),
                        ),
                        child: const Icon(
                          Icons.tune_rounded,
                          color: Colors.white70,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                // ========== SEARCH BAR ==========
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.12),
                      ),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 16),
                        Icon(Icons.search_rounded,
                            color: Colors.white.withValues(alpha: 0.5), size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: "Raleway",
                              fontSize: 14,
                            ),
                            onChanged: (val) => setState(() => _searchQuery = val),
                            decoration: InputDecoration(
                              hintText: "Search destinations...",
                              hintStyle: TextStyle(
                                color: Colors.white.withValues(alpha: 0.35),
                                fontFamily: "Raleway",
                                fontSize: 14,
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        if (_searchQuery.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: Icon(Icons.close_rounded,
                                  color: Colors.white.withValues(alpha: 0.5), size: 18),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ========== CATEGORY CHIPS ==========
                SizedBox(
                  height: 38,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final isSelected = _selectedCategory == index;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedCategory = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.only(right: 10),
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF4FC3F7)
                                : Colors.white.withValues(alpha: 0.07),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF4FC3F7)
                                  : Colors.white.withValues(alpha: 0.12),
                            ),
                            boxShadow: isSelected
                                ? [
                              BoxShadow(
                                color: const Color(0xFF4FC3F7)
                                    .withValues(alpha: 0.4),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              )
                            ]
                                : [],
                          ),
                          child: Center(
                            child: Text(
                              _categories[index],
                              style: TextStyle(
                                fontFamily: "Poppins",
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white.withValues(alpha: 0.6),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                // ========== RESULTS COUNT ==========
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${_filteredDestinations.length} Destinations Found",
                        style: TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                      ),
                      Icon(Icons.grid_view_rounded,
                          color: Colors.white.withValues(alpha: 0.5), size: 20),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // ========== DESTINATION GRID ==========
                Expanded(
                  child: _filteredDestinations.isEmpty
                      ? _buildEmptyState()
                      : GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    physics: const BouncingScrollPhysics(),
                    
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 220,  // har card max 220px wide
                      childAspectRatio: 0.72,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                    ),
                    itemCount: _filteredDestinations.length,
                    itemBuilder: (context, index) {
                      return _buildDestinationCard(
                          _filteredDestinations[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ========== DESTINATION CARD ==========
  Widget _buildDestinationCard(DestinationModel dest) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(
            colors: dest.gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: dest.gradientColors[1].withValues(alpha: 0.35),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [

            // Background icon (decorative)
            Positioned(
              right: -15,
              bottom: -15,
              child: Icon(
                dest.icon,
                size: 100,
                color: Colors.white.withValues(alpha: 0.07),
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Top row — icon + favorite
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.15),
                        ),
                        child: Icon(dest.icon,
                            color: dest.accentColor, size: 22),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() => dest.isFavorite = !dest.isFavorite);
                        },
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: Icon(
                            dest.isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            key: ValueKey(dest.isFavorite),
                            color: dest.isFavorite
                                ? Colors.redAccent
                                : Colors.white.withValues(alpha: 0.5),
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Tag
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: dest.accentColor.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      dest.tag,
                      style: TextStyle(
                        fontFamily: "Poppins",
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: dest.accentColor,
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

                  // Name
                  Text(
                    dest.name,
                    style: const TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),

                  // Country
                  Row(
                    children: [
                      Icon(Icons.location_on_rounded,
                          color: Colors.white.withValues(alpha: 0.5),
                          size: 12),
                      const SizedBox(width: 3),
                      Text(
                        dest.country,
                        style: TextStyle(
                          fontFamily: "Raleway",
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Bottom row — price + rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        dest.price,
                        style: TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: dest.accentColor,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star_rounded,
                              color: Colors.amber, size: 13),
                          const SizedBox(width: 3),
                          Text(
                            dest.rating.toString(),
                            style: const TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // Duration
                  Text(
                    dest.duration,
                    style: TextStyle(
                      fontFamily: "Raleway",
                      fontSize: 10,
                      color: Colors.white.withValues(alpha: 0.45),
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

  // ========== EMPTY STATE ==========
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.travel_explore_rounded,
            size: 70,
            color: Colors.white.withValues(alpha: 0.2),
          ),
          const SizedBox(height: 16),
          Text(
            "No destinations found",
            style: TextStyle(
              fontFamily: "Poppins",
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.4),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Try a different search or category",
            style: TextStyle(
              fontFamily: "Raleway",
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.3),
            ),
          ),
        ],
      ),
    );
  }
}

// 📦 Destination Model
class DestinationModel {
  final String name;
  final String country;
  final String price;
  final double rating;
  final int reviews;
  final String tag;
  final IconData icon;
  final List<Color> gradientColors;
  final Color accentColor;
  final String duration;
  bool isFavorite;

  DestinationModel({
    required this.name,
    required this.country,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.tag,
    required this.icon,
    required this.gradientColors,
    required this.accentColor,
    required this.duration,
    required this.isFavorite,
  });
}