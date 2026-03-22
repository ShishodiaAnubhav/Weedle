import 'package:flutter/material.dart';

class ProcessPage extends StatefulWidget {
  const ProcessPage({super.key});
  static route() => MaterialPageRoute(builder: (context) => ProcessPage());


  @override
  State<ProcessPage> createState() => _ProcessPageState();
}

class _ProcessPageState extends State<ProcessPage> {
  int? expandedIndex;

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
          'Our Process',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 40),

              // Main Heading
              _buildHeading(),

              const SizedBox(height: 16),

              // Subheading
              _buildSubheading(),

              const SizedBox(height: 40),

              // Expandable Steps
              _buildExpandableStep(
                index: 1,
                title: 'Share Your Requirements',
                icon: Icons.security_outlined,
                description: 'Tell us your business needs, goals, or challenges. We analyze your requirements to design the right IT solution for you.',
                imageHeight: 250,
              ),

              const SizedBox(height: 16),

              _buildExpandableStep(
                index: 2,
                title: 'Design & Develop Smart Solutions',
                icon: Icons.code_outlined,
                description: 'Our expert team designs and develops custom solutions tailored to your needs, using cutting-edge technology and best practices.',
                imageHeight: 250,
              ),

              const SizedBox(height: 16),

              _buildExpandableStep(
                index: 3,
                title: 'Deploy & Scale with Confidence',
                icon: Icons.cloud_upload_outlined,
                description: 'We deploy your solution seamlessly and provide ongoing support to ensure it scales with your business growth.',
                imageHeight: 250,
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeading() {
    return const Column(
      children: [
        Text(
          'Build It Once.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
            height: 1.2,
          ),
        ),
        Text(
          'Scale It Forever.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
            height: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildSubheading() {
    return RichText(
      textAlign: TextAlign.center,
      text: const TextSpan(
        children: [
          TextSpan(
            text: '3 Simple Steps ',
            style: TextStyle(
              color: Color(0xFF4D7EFF),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(
            text: 'to Power Your Business with Technology',
            style: TextStyle(
              color: Color(0xFFB4B9CC),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandableStep({
    required int index,
    required String title,
    required IconData icon,
    required String description,
    required double imageHeight,
  }) {
    final isExpanded = expandedIndex == index;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: const Color(0xFF2D3E6F),
              width: 1,
            ),
          ),
        ),
        child: Column(
          children: [
            // Header (always visible)
            InkWell(
              onTap: () {
                setState(() {
                  if (expandedIndex == index) {
                    expandedIndex = null;
                  } else {
                    expandedIndex = index;
                  }
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  children: [
                    // Number Badge
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF4D7EFF),
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '$index',
                          style: const TextStyle(
                            color: Color(0xFF4D7EFF),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 16),

                    // Title
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          color: isExpanded ? const Color(0xFF4D7EFF) : Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // Expand/Collapse Icon
                    Icon(
                      isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                      color: const Color(0xFF4D7EFF),
                      size: 24,
                    ),
                  ],
                ),
              ),
            ),

            // Expandable Content
            AnimatedCrossFade(
              firstChild: const SizedBox.shrink(),
              secondChild: _buildExpandedContent(icon, description, imageHeight),
              crossFadeState: isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedContent(IconData icon, String description, double imageHeight) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24, left: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Placeholder
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: imageHeight,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF1A2447),
                    const Color(0xFF0A0E27),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          const Color(0xFF00D4FF).withOpacity(0.3),
                          const Color(0xFF4D7EFF).withOpacity(0.2),
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: Icon(
                      Icons.business_center_outlined,
                      size: 60,
                      color: Colors.white.withOpacity(0.3),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Icon Badge
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1A2447),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF4D7EFF),
              size: 24,
            ),
          ),

          const SizedBox(height: 16),

          // Title (repeated for emphasis)
          const Text(
            'Share Your Requirements',
            style: TextStyle(
              color: Color(0xFF4D7EFF),
              fontSize: 18,
              fontWeight: FontWeight.w600,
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
    );
  }
}