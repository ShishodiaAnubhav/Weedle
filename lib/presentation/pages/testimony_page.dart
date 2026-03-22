import 'package:flutter/material.dart';

class TestimonialsPage extends StatelessWidget {
  const TestimonialsPage({super.key});
  static route() => MaterialPageRoute(builder: (context) => TestimonialsPage());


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
          'Testimonials',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 30),

              // Main Heading
              _buildHeading(),

              const SizedBox(height: 16),

              // Subheading
              _buildSubheading(),

              const SizedBox(height: 40),

              // Testimonial Cards
              _buildTestimonialCard(
                quote: '"From initial consultation to final deployment, the experience was outstanding. They helped us optimize our systems, improve security, and future-proof our operations."',
                name: 'Jane Cooper',
                position: 'Community Analyst',
                imagePlaceholder: Icons.person_outline,
              ),

              const SizedBox(height: 20),

              _buildTestimonialCard(
                quote: '"The latest went above and beyond to understand our infrastructure and provided clear solutions. Their expertise in cloud migration and automation made us didn\'t even break a sweat."',
                name: 'Jordan M.',
                position: 'Manager, SavantMax Solutions',
                imagePlaceholder: Icons.person_outline,
              ),

              const SizedBox(height: 20),

              _buildTestimonialCard(
                quote: '"We were impressed with how thoroughly the team analyzed our requirements and implemented exactly. Flexible solutions. Their communication and technical expertise made the entire process smooth and stress-free."',
                name: 'Bessie Cooper',
                position: 'Operations Director',
                imagePlaceholder: Icons.person_outline,
              ),

              const SizedBox(height: 60),

              // Footer
              _buildFooter(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeading() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        'Trusted by businesses that value technology, security, and growth.',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.w600,
          height: 1.3,
        ),
      ),
    );
  }

  Widget _buildSubheading() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Text(
        'Join organizations world-rely on our IT expertise to build secure, scalable, and future-ready digital solutions.',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Color(0xFFB4B9CC),
          fontSize: 13,
          height: 1.6,
        ),
      ),
    );
  }

  Widget _buildTestimonialCard({
    required String quote,
    required String name,
    required String position,
    required IconData imagePlaceholder,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF0F1433),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFF1E2952),
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quote Text
            Text(
              quote,
              style: const TextStyle(
                color: Color(0xFFE5E7EB),
                fontSize: 14,
                height: 1.6,
                fontStyle: FontStyle.italic,
              ),
            ),

            const SizedBox(height: 20),

            // Author Info
            Row(
              children: [
                // Profile Image Placeholder
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        const Color(0xFF4D7EFF).withOpacity(0.3),
                        const Color(0xFF1A2447),
                      ],
                    ),
                  ),
                  child: Icon(
                    imagePlaceholder,
                    color: Colors.white.withOpacity(0.6),
                    size: 24,
                  ),
                ),

                const SizedBox(width: 12),

                // Name and Position
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        position,
                        style: const TextStyle(
                          color: Color(0xFFB4B9CC),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Color(0xFF1E2952),
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          // Logo
          Image.asset(
              'assets/images/wImage.png',
              width: 80,
              height: 80
          ),
          RichText(
            text: const TextSpan(
              children: [
                TextSpan(
                  text: 'Wheedle',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: 'Technologies',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 32),

          // Navigation Links
          Wrap(
            spacing: 20,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              _buildFooterLink('Home'),
              _buildFooterLink('Our Services'),
              _buildFooterLink('Process'),
              _buildFooterLink('About'),
              _buildFooterLink('Contact Us'),
            ],
          ),

          const SizedBox(height: 32),

          // Social Media Icons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialIcon(Icons.language),
              const SizedBox(width: 20),
              _buildSocialIcon(Icons.business),
              const SizedBox(width: 20),
              _buildSocialIcon(Icons.camera_alt_outlined),
            ],
          ),

          const SizedBox(height: 32),

          // Legal Links
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildFooterLink('Terms & Conditions', isSmall: true),
              const SizedBox(width: 20),
              _buildFooterLink('Privacy Policy', isSmall: true),
            ],
          ),

          const SizedBox(height: 20),

          // Copyright
          Text(
            '© 2025 WheedleTechnologies. All Rights Reserved',
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLink(String text, {bool isSmall = false}) {
    return GestureDetector(
      onTap: () {},
      child: Text(
        text,
        style: TextStyle(
          color: const Color(0xFFB4B9CC),
          fontSize: isSmall ? 12 : 14,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFF1A2447),
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF2D3E6F),
          width: 1,
        ),
      ),
      child: Icon(
        icon,
        color: Colors.white,
        size: 20,
      ),
    );
  }
}