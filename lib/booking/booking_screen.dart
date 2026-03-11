import 'package:flutter/material.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen>
    with TickerProviderStateMixin {

  late AnimationController _fadeController;
  late Animation<double> _fadeAnim;

  int _selectedTab = 0;
  final List<String> _tabs = ["All", "Upcoming", "Completed", "Cancelled"];

  final List<BookingModel> _bookings = [
    BookingModel(
      destination: "Bali, Indonesia",
      hotel: "Ubud Royal Palace Resort",
      checkIn: "15 Mar 2025",
      checkOut: "22 Mar 2025",
      price: "\$1,249",
      status: BookingStatus.upcoming,
      icon: Icons.waves_rounded,
      gradientColors: [Color(0xFF134E5E), Color(0xFF71B280)],
      accentColor: Color(0xFF80CBC4),
      travelers: 2,
      bookingId: "TM-2025-0312",
    ),
    BookingModel(
      destination: "Paris, France",
      hotel: "Le Grand Hotel Paris",
      checkIn: "10 Apr 2025",
      checkOut: "15 Apr 2025",
      price: "\$899",
      status: BookingStatus.upcoming,
      icon: Icons.location_city_rounded,
      gradientColors: [Color(0xFF2D1B69), Color(0xFF11998E)],
      accentColor: Color(0xFFFFD700),
      travelers: 1,
      bookingId: "TM-2025-0287",
    ),
    BookingModel(
      destination: "Swiss Alps",
      hotel: "Alpine Luxury Chalet",
      checkIn: "20 Dec 2024",
      checkOut: "27 Dec 2024",
      price: "\$1,599",
      status: BookingStatus.completed,
      icon: Icons.terrain_rounded,
      gradientColors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
      accentColor: Color(0xFFE0E0E0),
      travelers: 3,
      bookingId: "TM-2024-1189",
    ),
    BookingModel(
      destination: "Maldives",
      hotel: "Ocean Breeze Overwater Villa",
      checkIn: "05 Jan 2025",
      checkOut: "12 Jan 2025",
      price: "\$2,199",
      status: BookingStatus.completed,
      icon: Icons.beach_access_rounded,
      gradientColors: [Color(0xFF0077B6), Color(0xFF00B4D8)],
      accentColor: Color(0xFF90E0EF),
      travelers: 2,
      bookingId: "TM-2025-0045",
    ),
    BookingModel(
      destination: "Tokyo, Japan",
      hotel: "Shinjuku Park Hotel",
      checkIn: "18 Feb 2025",
      checkOut: "25 Feb 2025",
      price: "\$1,099",
      status: BookingStatus.cancelled,
      icon: Icons.temple_buddhist_rounded,
      gradientColors: [Color(0xFF2D1B69), Color(0xFFE91E63)],
      accentColor: Color(0xFFF48FB1),
      travelers: 2,
      bookingId: "TM-2025-0198",
    ),
  ];

  List<BookingModel> get _filteredBookings {
    if (_selectedTab == 0) return _bookings;
    if (_selectedTab == 1) return _bookings.where((b) => b.status == BookingStatus.upcoming).toList();
    if (_selectedTab == 2) return _bookings.where((b) => b.status == BookingStatus.completed).toList();
    return _bookings.where((b) => b.status == BookingStatus.cancelled).toList();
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
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.08),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                          ),
                          child: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white70, size: 17),
                        ),
                      ),
                      Column(
                        children: [
                          const Text(
                            "My Bookings",
                            style: TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "${_bookings.length} total bookings",
                            style: TextStyle(
                              fontFamily: "Raleway",
                              fontSize: 12,
                              color: Colors.white.withValues(alpha: 0.45),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.08),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                        ),
                        child: const Icon(Icons.search_rounded,
                            color: Colors.white70, size: 20),
                      ),
                    ],
                  ),
                ),

                // ========== SUMMARY CARDS ==========
                SizedBox(
                  height: 90,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _buildSummaryCard("Upcoming",
                          _bookings.where((b) => b.status == BookingStatus.upcoming).length.toString(),
                          Icons.flight_takeoff_rounded, const Color(0xFF4FC3F7)),
                      _buildSummaryCard("Completed",
                          _bookings.where((b) => b.status == BookingStatus.completed).length.toString(),
                          Icons.check_circle_rounded, const Color(0xFF4CAF50)),
                      _buildSummaryCard("Cancelled",
                          _bookings.where((b) => b.status == BookingStatus.cancelled).length.toString(),
                          Icons.cancel_rounded, Colors.redAccent),
                      _buildSummaryCard("Total Spent", "\$6,045",
                          Icons.account_balance_wallet_rounded, const Color(0xFFFFB74D)),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ========== TAB FILTER ==========
                SizedBox(
                  height: 38,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _tabs.length,
                    itemBuilder: (context, index) {
                      final isSelected = _selectedTab == index;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedTab = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.only(right: 10),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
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
                                ? [BoxShadow(
                              color: const Color(0xFF4FC3F7).withValues(alpha: 0.4),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            )]
                                : [],
                          ),
                          child: Center(
                            child: Text(
                              _tabs[index],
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

                const SizedBox(height: 16),

                // ========== BOOKINGS LIST ==========
                Expanded(
                  child: _filteredBookings.isEmpty
                      ? _buildEmptyState()
                      : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    physics: const BouncingScrollPhysics(),
                    itemCount: _filteredBookings.length,
                    itemBuilder: (context, index) {
                      return _buildBookingCard(_filteredBookings[index]);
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

  // ========== SUMMARY CARD ==========
  Widget _buildSummaryCard(String label, String value, IconData icon, Color color) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: color.withValues(alpha: 0.08),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.15),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontFamily: "Poppins",
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: "Raleway",
                    fontSize: 10,
                    color: Colors.white.withValues(alpha: 0.45),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ========== BOOKING CARD ==========
  Widget _buildBookingCard(BookingModel booking) {
    final statusColor = booking.status == BookingStatus.upcoming
        ? const Color(0xFF4FC3F7)
        : booking.status == BookingStatus.completed
        ? const Color(0xFF4CAF50)
        : Colors.redAccent;

    final statusText = booking.status == BookingStatus.upcoming
        ? "Upcoming"
        : booking.status == BookingStatus.completed
        ? "Completed"
        : "Cancelled";

    final statusIcon = booking.status == BookingStatus.upcoming
        ? Icons.flight_takeoff_rounded
        : booking.status == BookingStatus.completed
        ? Icons.check_circle_rounded
        : Icons.cancel_rounded;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [
            booking.gradientColors[0].withValues(alpha: 0.8),
            booking.gradientColors[1].withValues(alpha: 0.6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: booking.gradientColors[1].withValues(alpha: 0.25),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [

          // Background decorative icon
          Positioned(
            right: -10,
            bottom: -10,
            child: Icon(
              booking.icon,
              size: 90,
              color: Colors.white.withValues(alpha: 0.05),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Top row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Destination icon + name
                    Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                          child: Icon(booking.icon, color: booking.accentColor, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              booking.destination,
                              style: const TextStyle(
                                fontFamily: "Poppins",
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              booking.hotel,
                              style: TextStyle(
                                fontFamily: "Raleway",
                                fontSize: 11,
                                color: Colors.white.withValues(alpha: 0.55),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    // Status badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: statusColor.withValues(alpha: 0.35)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(statusIcon, color: statusColor, size: 11),
                          const SizedBox(width: 4),
                          Text(
                            statusText,
                            style: TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: statusColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Divider
                Divider(color: Colors.white.withValues(alpha: 0.1), height: 1),

                const SizedBox(height: 14),

                // Check in / Check out
                Row(
                  children: [
                    Expanded(
                      child: _buildDateInfo(
                          "Check In", booking.checkIn, Icons.login_rounded),
                    ),
                    Container(
                      width: 1,
                      height: 35,
                      color: Colors.white.withValues(alpha: 0.1),
                    ),
                    Expanded(
                      child: _buildDateInfo(
                          "Check Out", booking.checkOut, Icons.logout_rounded),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Bottom row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Travelers
                    Row(
                      children: [
                        Icon(Icons.people_rounded,
                            color: Colors.white.withValues(alpha: 0.45), size: 15),
                        const SizedBox(width: 5),
                        Text(
                          "${booking.travelers} Travelers",
                          style: TextStyle(
                            fontFamily: "Raleway",
                            fontSize: 12,
                            color: Colors.white.withValues(alpha: 0.55),
                          ),
                        ),
                      ],
                    ),

                    // Booking ID
                    Text(
                      booking.bookingId,
                      style: TextStyle(
                        fontFamily: "Poppins",
                        fontSize: 11,
                        color: Colors.white.withValues(alpha: 0.35),
                      ),
                    ),

                    // Price
                    Text(
                      booking.price,
                      style: TextStyle(
                        fontFamily: "Poppins",
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: booking.accentColor,
                      ),
                    ),
                  ],
                ),

                // Action buttons for upcoming
                if (booking.status == BookingStatus.upcoming) ...[
                  const SizedBox(height: 14),
                  Divider(color: Colors.white.withValues(alpha: 0.08), height: 1),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _showCancelDialog(),
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.redAccent.withValues(alpha: 0.1),
                              border: Border.all(
                                  color: Colors.redAccent.withValues(alpha: 0.3)),
                            ),
                            child: const Center(
                              child: Text(
                                "Cancel",
                                style: TextStyle(
                                  fontFamily: "Poppins",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.redAccent,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFF1565C0),
                                const Color(0xFF4FC3F7),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF4FC3F7).withValues(alpha: 0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Text(
                              "View Details",
                              style: TextStyle(
                                fontFamily: "Poppins",
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],

                // Review button for completed
                if (booking.status == BookingStatus.completed) ...[
                  const SizedBox(height: 12),
                  Divider(color: Colors.white.withValues(alpha: 0.08), height: 1),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 38,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color(0xFF4CAF50).withValues(alpha: 0.1),
                            border: Border.all(
                                color: const Color(0xFF4CAF50).withValues(alpha: 0.3)),
                          ),
                          child: const Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.star_rounded,
                                    color: Color(0xFF4CAF50), size: 14),
                                SizedBox(width: 5),
                                Text(
                                  "Write Review",
                                  style: TextStyle(
                                    fontFamily: "Poppins",
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF4CAF50),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          height: 38,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white.withValues(alpha: 0.07),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
                          ),
                          child: const Center(
                            child: Text(
                              "Book Again",
                              style: TextStyle(
                                fontFamily: "Poppins",
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white70,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ========== DATE INFO ==========
  Widget _buildDateInfo(String label, String date, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white.withValues(alpha: 0.4), size: 12),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontFamily: "Raleway",
                  fontSize: 10,
                  color: Colors.white.withValues(alpha: 0.4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            date,
            style: const TextStyle(
              fontFamily: "Poppins",
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // ========== EMPTY STATE ==========
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.calendar_today_rounded,
              size: 65, color: Colors.white.withValues(alpha: 0.15)),
          const SizedBox(height: 16),
          Text(
            "No bookings found",
            style: TextStyle(
              fontFamily: "Poppins",
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.35),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Your trips will appear here",
            style: TextStyle(
              fontFamily: "Raleway",
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.25),
            ),
          ),
        ],
      ),
    );
  }

  // ========== CANCEL DIALOG ==========
  void _showCancelDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF0D2137),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          "Cancel Booking?",
          style: TextStyle(
            fontFamily: "Poppins",
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        content: Text(
          "Are you sure you want to cancel this booking?",
          style: TextStyle(
            fontFamily: "Raleway",
            color: Colors.white.withValues(alpha: 0.6),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("No, Keep It",
                style: TextStyle(fontFamily: "Poppins", color: Color(0xFF4FC3F7))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () => Navigator.pop(context),
            child: const Text("Yes, Cancel",
                style: TextStyle(fontFamily: "Poppins", color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

// ========== MODELS ==========
enum BookingStatus { upcoming, completed, cancelled }

class BookingModel {
  final String destination;
  final String hotel;
  final String checkIn;
  final String checkOut;
  final String price;
  final BookingStatus status;
  final IconData icon;
  final List<Color> gradientColors;
  final Color accentColor;
  final int travelers;
  final String bookingId;

  const BookingModel({
    required this.destination,
    required this.hotel,
    required this.checkIn,
    required this.checkOut,
    required this.price,
    required this.status,
    required this.icon,
    required this.gradientColors,
    required this.accentColor,
    required this.travelers,
    required this.bookingId,
  });
}