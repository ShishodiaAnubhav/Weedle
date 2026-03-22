import 'package:flutter/material.dart';

class FeaturesPage extends StatelessWidget {
  const FeaturesPage({super.key});
  static route() => MaterialPageRoute(builder: (context) => FeaturesPage());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E27),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Features',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 40),

              // Badge
              _buildBadge(),

              const SizedBox(height: 24),

              // Main Heading
              _buildHeading(),

              const SizedBox(height: 40),

              // Feature Cards
              _buildFeatureCard(
                icon: Icons.person_outline,
                title: 'Custom Software Solutions',
                description: 'Tailored applications designed to meet your business goals, built for performance, scalability, and security.',
              ),

              const SizedBox(height: 20),

              _buildFeatureCard(
                icon: Icons.build_outlined,
                title: 'Smart Automation',
                description: 'Automate workflows and operations to improve efficiency, reduce manual effort, and boost productivity.',
              ),

              const SizedBox(height: 20),

              _buildFeatureCard(
                icon: Icons.settings_suggest_outlined,
                title: 'System Integration',
                description: 'Seamlessly connect your tools, platforms, and services for smooth data flow and better performance.',
              ),

              const SizedBox(height: 20),

              _buildFeatureCard(
                icon: Icons.cloud_outlined,
                title: 'Cloud & Infrastructure',
                description: 'Secure, scalable cloud solutions to support your business growth and ensure high availability.',
              ),

              const SizedBox(height: 40),

              // CTA Button
              _buildCTAButton(),

              const SizedBox(height: 40),
            ],
          ),
        ),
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
        'KEY FEATURES',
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
        'Everything You Need to Power Your Business Digitally',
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

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFF0F1433),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFF1E2952),
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon Container
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF4D7EFF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 28,
              ),
            ),

            const SizedBox(height: 20),

            // Title
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),

            const SizedBox(height: 12),

            // Description
            Text(
              description,
              style: const TextStyle(
                color: Color(0xFFB4B9CC),
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCTAButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xFF0A0E27),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            elevation: 0,
          ),
          child: const Text(
            'Explore All Services',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}