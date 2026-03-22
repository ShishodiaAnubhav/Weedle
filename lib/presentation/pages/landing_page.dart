import 'package:flutter/material.dart';
import 'package:wheedle/presentation/pages/process_page.dart';
import 'package:wheedle/presentation/pages/feature_page.dart';
import 'package:wheedle/presentation/pages/category_page.dart';
import 'package:wheedle/presentation/pages/testimony_page.dart';


class LandingPage extends StatefulWidget {
  const LandingPage({super.key});
  static route() => MaterialPageRoute(builder: (context) => LandingPage());

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  bool isMenuOpen = false;

  void toggleMenu() {
    setState(() {
      isMenuOpen = !isMenuOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      body: Stack(
        children: [
          // Main Content
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Header
                  _buildHeader(),

                  const SizedBox(height: 40),

                  // Badge
                  _buildBadge(),

                  const SizedBox(height: 32),

                  // Main Heading
                  _buildHeading(),

                  const SizedBox(height: 24),

                  // Subheading
                  _buildSubheading(),

                  const SizedBox(height: 32),

                  // CTA Buttons
                  _buildCTAButtons(context),

                  const SizedBox(height: 40),

                  // Hero Image
                  _buildHeroImage(),

                  const SizedBox(height: 60),

                  // Client Logos Section
                  _buildClientLogos(),

                  const SizedBox(height: 60),

                  // Vision Section
                  _buildVisionSection(),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          // Navigation Drawer Overlay
          if (isMenuOpen)
            GestureDetector(
              onTap: toggleMenu,
              child: Container(
                color: Colors.black.withOpacity(0.85),
                child: SafeArea(
                  child: Column(
                    children: [
                      // Close Button
                      Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: GestureDetector(
                            onTap: toggleMenu,
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      // Menu Items
                      _buildMenuItem('Home'),
                      _buildMenuItem('Our Services'),
                      _buildMenuItem('Pricing'),
                      _buildMenuItem('Blog'),
                      _buildMenuItem('About'),

                      const Spacer(),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(String title) {
    return GestureDetector(
      onTap: () {
        // Handle navigation
        switch (title) {
          case 'Our Services':
            Navigator.push(context, FeaturesPage.route());
            break;
          case 'About':
            Navigator.push(context, TestimonialsPage.route());
            break;
        }
        toggleMenu();
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Row(
            children: [
              RichText(
                text: TextSpan(
                  children: [

                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle, // Aligns the widget vertically
                      child: Image.asset(
                          'assets/images/wImage.png',
                          width: 40,
                          height: 40
                      ),
                    ),

                    TextSpan(
                      text: 'heedle',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: 'Technologies',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Menu Icon
          GestureDetector(
            onTap: toggleMenu,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.menu,
                color: Color(0xFF0A0E27),
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2447),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: const Color(0xFF2D3E6F),
          width: 1,
        ),
      ),
      child: const Text(
        'MODERN IT SERVICES',
        style: TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildHeading() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        'Empowering Businesses with Smart Digital Solutions',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
          height: 1.3,
        ),
      ),
    );
  }

  Widget _buildSubheading() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Text(
        'Delivering scalable IT services, innovative software, and secure digital solutions to help your business grow faster and smarter.',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Color(0xFFB4B9CC),
          fontSize: 14,
          height: 1.6,
        ),
      ),
    );
  }

  Widget _buildCTAButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          // Primary Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4D7EFF),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.rocket_launch_outlined, size: 20),
                  const SizedBox(width: 8),
                  const Text(
                    'Get a Free Consultation',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Secondary Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, BusinessCategoriesPage.route());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF0A0E27),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Talk to Our Experts',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroImage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 240,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF1A2447),
                const Color(0xFF0A0E27),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            children: [
              Image.asset(
                'assets/images/image1.png',
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildClientLogos() {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Empowering 1,000+ organizations with reliable and scalable IT services',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ),

        const SizedBox(height: 32),

        // Client Logos Row
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              _buildClientLogo('DataVault', Icons.storage_outlined),
              const SizedBox(width: 32),
              _buildClientLogo('CloudSync', Icons.cloud_outlined),
              const SizedBox(width: 32),
              _buildClientLogo('NexusAI', Icons.hub_outlined),
              const SizedBox(width: 32),
              _buildClientLogo('FlowMetric', Icons.bar_chart_outlined),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildClientLogo(String name, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          color: Colors.white,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildVisionSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Vision Headings
          const Text(
            'Your Vision.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w300,
              height: 1.2,
            ),
          ),
          const Text(
            'Our Technology.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w300,
              height: 1.2,
            ),
          ),
          const Text(
            'Smarter Solutions.',
            style: TextStyle(
              color: Color(0xFFB4B9CC),
              fontSize: 32,
              fontWeight: FontWeight.w300,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 24),

          // Description
          const Text(
            'We deliver powerful IT services tailored to your business goals from development to deployment, all built for performance, security, and scalability.',
            style: TextStyle(
              color: Color(0xFFB4B9CC),
              fontSize: 14,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 32),

          // Features List
          _buildFeatureItem('Custom software & web solutions'),
          const SizedBox(height: 16),
          _buildFeatureItem('Reliable IT support & consulting'),
          const SizedBox(height: 16),
          _buildFeatureItem('Scalable systems built for growth'),

          const SizedBox(height: 32),

          // Start Now Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, ProcessPage.route());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF0A0E27),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Start Now',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),

          // Futuristic Image
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              height: 280,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF4D7EFF).withOpacity(0.4),
                    const Color(0xFF00D4FF).withOpacity(0.3),
                    const Color(0xFFFF00FF).withOpacity(0.2),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/image2.png',
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: const BoxDecoration(
            color: Color(0xFF4D7EFF),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.check,
            color: Colors.white,
            size: 16,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}