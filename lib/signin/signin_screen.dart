import 'package:flutter/material.dart';
import 'package:travel_mate_ui/login/login_screen.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen>
    with TickerProviderStateMixin {

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;
  bool _agreeToTerms = false;

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _cardSlideAnim;
  late Animation<Offset> _titleSlideAnim;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnim = CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);

    _titleSlideAnim = Tween<Offset>(
      begin: const Offset(0, -0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(
        parent: _slideController, curve: Curves.easeOutCubic));

    _cardSlideAnim = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(
        parent: _slideController, curve: Curves.easeOutCubic));

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  void _handleSignup() async {
    if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            "Please agree to Terms & Conditions",
            style: TextStyle(fontFamily: "Raleway"),
          ),
          backgroundColor: Colors.redAccent.withValues(alpha: 0.9),
          behavior: SnackBarBehavior.floating,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.12),
              border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
            ),
            child: const Icon(Icons.arrow_back_ios_new,
                color: Colors.white, size: 16),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [

          // 🎨 Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF071A2C),
                  Color(0xFF0A2540),
                  Color(0xFF0D3B5E),
                  Color(0xFF0A4A6E),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: [0.0, 0.35, 0.7, 1.0],
              ),
            ),
          ),

          // 🔵 Top-left orb
          Positioned(
            top: -70,
            left: -70,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF00BCD4).withValues(alpha: 0.3),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // 🔵 Bottom-right orb
          Positioned(
            bottom: -50,
            right: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF1565C0).withValues(alpha: 0.35),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // ✨ Dot pattern
          Positioned.fill(
            child: CustomPaint(painter: _DotPatternPainter()),
          ),

          // 🏔️ Travel image top
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.3,
            child: ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                colors: [
                  Colors.black.withValues(alpha: 0.25),
                  const Color(0xFF071A2C),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ).createShader(bounds),
              blendMode: BlendMode.multiply,
              child: Image.asset(
                "assets/login.jpg",
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: const Color(0xFF071A2C),
                ),
              ),
            ),
          ),

          // 📱 Main Content
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [

                  const SizedBox(height: 20),

                  // 🌍 Logo + Title
                  SlideTransition(
                    position: _titleSlideAnim,
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: Column(
                        children: [
                          Container(
                            width: 75,
                            height: 75,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withValues(alpha: 0.08),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.2),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF00BCD4)
                                      .withValues(alpha: 0.4),
                                  blurRadius: 20,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Image.asset(
                                "assets/logo.png",
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.travel_explore_rounded,
                                    color: Colors.white, size: 28),
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),

                          const Text(
                            "TravelMate",
                            style: TextStyle(
                              fontFamily: "Poppins",
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 1.5,
                            ),
                          ),

                          const SizedBox(height: 4),

                          const Text(
                            "Join millions of travelers 🌏",
                            style: TextStyle(
                              fontFamily: "Raleway",
                              fontSize: 13,
                              color: Colors.white54,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // 🃏 Glassmorphism Card
                  SlideTransition(
                    position: _cardSlideAnim,
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 22),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 28),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.06),
                          borderRadius: BorderRadius.circular(32),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.13),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.35),
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              const Text(
                                "Create Account",
                                style: TextStyle(
                                  fontFamily: "Poppins",
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                "Fill in the details to get started",
                                style: TextStyle(
                                  fontFamily: "Raleway",
                                  fontSize: 13,
                                  color: Colors.white54,
                                ),
                              ),

                              const SizedBox(height: 24),

                              _buildLabel("Full Name"),
                              const SizedBox(height: 8),
                              _buildField(
                                controller: _nameController,
                                hint: "John Doe",
                                icon: Icons.person_outline_rounded,
                                validator: (val) {
                                  if (val == null || val.isEmpty)
                                    return "Name required";
                                  if (val.length < 3) return "Name too short";
                                  return null;
                                },
                              ),

                              const SizedBox(height: 18),

                              _buildLabel("Email Address"),
                              const SizedBox(height: 8),
                              _buildField(
                                controller: _emailController,
                                hint: "you@example.com",
                                icon: Icons.email_outlined,
                                keyboardType: TextInputType.emailAddress,
                                validator: (val) {
                                  if (val == null || val.isEmpty)
                                    return "Email required";
                                  if (!val.contains('@'))
                                    return "Enter valid email";
                                  return null;
                                },
                              ),

                              const SizedBox(height: 18),

                              _buildLabel("Password"),
                              const SizedBox(height: 8),
                              _buildField(
                                controller: _passwordController,
                                hint: "Min 6 characters",
                                icon: Icons.lock_outline_rounded,
                                obscure: _obscurePassword,
                                onToggle: () => setState(() =>
                                _obscurePassword = !_obscurePassword),
                                validator: (val) {
                                  if (val == null || val.isEmpty)
                                    return "Password required";
                                  if (val.length < 6)
                                    return "Min 6 characters";
                                  return null;
                                },
                              ),

                              const SizedBox(height: 18),

                              _buildLabel("Confirm Password"),
                              const SizedBox(height: 8),
                              _buildField(
                                controller: _confirmController,
                                hint: "Re-enter password",
                                icon: Icons.lock_outline_rounded,
                                obscure: _obscureConfirm,
                                onToggle: () => setState(
                                        () => _obscureConfirm = !_obscureConfirm),
                                validator: (val) {
                                  if (val == null || val.isEmpty)
                                    return "Please confirm password";
                                  if (val != _passwordController.text)
                                    return "Passwords do not match";
                                  return null;
                                },
                              ),

                              const SizedBox(height: 20),

                              // Terms & Conditions
                              GestureDetector(
                                onTap: () => setState(
                                        () => _agreeToTerms = !_agreeToTerms),
                                child: Row(
                                  children: [
                                    AnimatedContainer(
                                      duration:
                                      const Duration(milliseconds: 200),
                                      width: 22,
                                      height: 22,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                        color: _agreeToTerms
                                            ? const Color(0xFF00BCD4)
                                            : Colors.transparent,
                                        border: Border.all(
                                          color: _agreeToTerms
                                              ? const Color(0xFF00BCD4)
                                              : Colors.white
                                              .withValues(alpha: 0.3),
                                          width: 1.5,
                                        ),
                                      ),
                                      child: _agreeToTerms
                                          ? const Icon(Icons.check,
                                          color: Colors.white, size: 14)
                                          : null,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: RichText(
                                        text: TextSpan(
                                          style: TextStyle(
                                            fontFamily: "Raleway",
                                            fontSize: 12,
                                            color: Colors.white
                                                .withValues(alpha: 0.5),
                                          ),
                                          children: const [
                                            TextSpan(text: "I agree to the "),
                                            TextSpan(
                                              text: "Terms & Conditions",
                                              style: TextStyle(
                                                color: Color(0xFF4FC3F7),
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            TextSpan(text: " and "),
                                            TextSpan(
                                              text: "Privacy Policy",
                                              style: TextStyle(
                                                color: Color(0xFF4FC3F7),
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 28),

                              // CREATE ACCOUNT BUTTON
                              SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding: EdgeInsets.zero,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                  onPressed:
                                  _isLoading ? null : _handleSignup,
                                  child: Ink(
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFF006064),
                                          Color(0xFF00897B),
                                          Color(0xFF00BCD4),
                                        ],
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFF00BCD4)
                                              .withValues(alpha: 0.45),
                                          blurRadius: 16,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: _isLoading
                                          ? const SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2.5,
                                        ),
                                      )
                                          : const Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Create Account",
                                            style: TextStyle(
                                              fontFamily: "Poppins",
                                              fontSize: 17,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Icon(
                                            Icons.rocket_launch_rounded,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 28),

                              // OR DIVIDER
                              Row(
                                children: [
                                  Expanded(
                                    child: Divider(
                                      color:
                                      Colors.white.withValues(alpha: 0.12),
                                      thickness: 1,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14),
                                    child: Text(
                                      "or sign up with",
                                      style: TextStyle(
                                        fontFamily: "Raleway",
                                        fontSize: 12,
                                        color: Colors.white
                                            .withValues(alpha: 0.35),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(
                                      color:
                                      Colors.white.withValues(alpha: 0.12),
                                      thickness: 1,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 22),

                              // ✅ SOCIAL BUTTONS — FIXED
                              Row(
                                children: [
                                  _socialButton("assets/google.png"),
                                  _socialButton("assets/facebook.png"),
                                  _socialButton("assets/apple.png"),
                                ],
                              ),

                              const SizedBox(height: 26),

                              // LOGIN LINK
                              Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Already have an account? ",
                                      style: TextStyle(
                                        fontFamily: "Raleway",
                                        color: Colors.white
                                            .withValues(alpha: 0.45),
                                        fontSize: 13,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (_) =>
                                              const LoginScreen()),
                                        );
                                      },
                                      child: const Text(
                                        "Login",
                                        style: TextStyle(
                                          fontFamily: "Poppins",
                                          color: Color(0xFF4FC3F7),
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🏷️ Label
  Widget _buildLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        fontFamily: "Poppins",
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Colors.white.withValues(alpha: 0.7),
      ),
    );
  }

  // 📝 Input Field
  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
    VoidCallback? onToggle,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      validator: validator,
      style: const TextStyle(
        color: Colors.white,
        fontFamily: "Raleway",
        fontSize: 15,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: Colors.white.withValues(alpha: 0.28),
          fontFamily: "Raleway",
          fontSize: 14,
        ),
        prefixIcon: Icon(icon,
            color: Colors.white.withValues(alpha: 0.45), size: 20),
        suffixIcon: onToggle != null
            ? IconButton(
          icon: Icon(
            obscure
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: Colors.white.withValues(alpha: 0.45),
            size: 20,
          ),
          onPressed: onToggle,
        )
            : null,
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.07),
        contentPadding:
        const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
          BorderSide(color: Colors.white.withValues(alpha: 0.1)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
          BorderSide(color: Colors.white.withValues(alpha: 0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
          const BorderSide(color: Color(0xFF00BCD4), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
          const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
          const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
        errorStyle: const TextStyle(
            color: Colors.redAccent, fontFamily: "Raleway"),
      ),
    );
  }

  // ✅ FIXED Social Button — Expanded use kiya
  Widget _socialButton(String asset) {
    return Expanded(
      child: Container(
        height: 48,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.13),
            width: 1,
          ),
        ),
        child: Center(
          child: Image.asset(
            asset,
            height: 22,
            width: 22,
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.language,
              color: Colors.white54,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }

} // ← _SigninScreenState END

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