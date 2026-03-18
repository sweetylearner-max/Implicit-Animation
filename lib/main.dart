import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AnimationScreen(),
    );
  }
}

class AnimationScreen extends StatefulWidget {
  const AnimationScreen({super.key});

  @override
  State<AnimationScreen> createState() => _AnimationScreenState();
}

class _AnimationScreenState extends State<AnimationScreen> {
  // ── States ──
  bool _isExpanded = false;
  bool _isVisible = true;
  bool _isMoved = false;
  bool _isRotated = false;
  int _selectedDemo = 0;

  final List<Map<String, dynamic>> demos = [
    {
      'title': 'AnimatedContainer',
      'icon': Icons.crop_square_rounded,
      'desc': 'Size, Color, Border Radius',
    },
    {
      'title': 'AnimatedOpacity',
      'icon': Icons.opacity_rounded,
      'desc': 'Fade In / Fade Out',
    },
    {
      'title': 'AnimatedAlign',
      'icon': Icons.swap_vert_rounded,
      'desc': 'Position Movement',
    },
    {
      'title': 'AnimatedRotation',
      'icon': Icons.rotate_right_rounded,
      'desc': 'Rotation Animation',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),
      body: Column(
        children: [
          // ── Header ──
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 56, 24, 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF3F51B5), Color(0xFF00BCD4)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.animation_rounded,
                      color: Colors.white, size: 28),
                ),
                const SizedBox(height: 14),
                const Text(
                  "Implicit Animations",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "No controller needed!",
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 20),

                // ── Demo Selector ──
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: demos.length,
                    itemBuilder: (context, index) {
                      final isSelected = index == _selectedDemo;
                      return GestureDetector(
                        onTap: () => setState(() {
                          _selectedDemo = index;
                          _isExpanded = false;
                          _isVisible = true;
                          _isMoved = false;
                          _isRotated = false;
                        }),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(right: 10),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.white
                                : Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            demos[index]['title'],
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: isSelected
                                  ? const Color(0xFF3F51B5)
                                  : Colors.white,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ── Demo Area ──
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  // Info Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 12,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF3F51B5), Color(0xFF00BCD4)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            demos[_selectedDemo]['icon'],
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              demos[_selectedDemo]['title'],
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E1E2E),
                              ),
                            ),
                            Text(
                              demos[_selectedDemo]['desc'],
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Animation Preview
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: _buildDemo(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Animate Button
                  GestureDetector(
                    onTap: _triggerAnimation,
                    child: Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF3F51B5), Color(0xFF00BCD4)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF3F51B5).withOpacity(0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.play_arrow_rounded,
                              color: Colors.white, size: 26),
                          SizedBox(width: 8),
                          Text(
                            "Animate!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _triggerAnimation() {
    setState(() {
      switch (_selectedDemo) {
        case 0:
          _isExpanded = !_isExpanded;
          break;
        case 1:
          _isVisible = !_isVisible;
          break;
        case 2:
          _isMoved = !_isMoved;
          break;
        case 3:
          _isRotated = !_isRotated;
          break;
      }
    });
  }

  Widget _buildDemo() {
    switch (_selectedDemo) {
      case 0:
        return _buildContainerDemo();
      case 1:
        return _buildOpacityDemo();
      case 2:
        return _buildAlignDemo();
      case 3:
        return _buildRotationDemo();
      default:
        return _buildContainerDemo();
    }
  }

  // ── AnimatedContainer ──
  Widget _buildContainerDemo() {
    return Center(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        width: _isExpanded ? 220 : 100,
        height: _isExpanded ? 220 : 100,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _isExpanded
                ? [Color(0xFF3F51B5), Color(0xFF00BCD4)]
                : [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(_isExpanded ? 40 : 20),
          boxShadow: [
            BoxShadow(
              color: (_isExpanded
                      ? const Color(0xFF3F51B5)
                      : const Color(0xFFFF6B6B))
                  .withOpacity(0.4),
              blurRadius: _isExpanded ? 30 : 10,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: Icon(
            _isExpanded ? Icons.expand_less_rounded : Icons.expand_more_rounded,
            color: Colors.white,
            size: _isExpanded ? 50 : 30,
          ),
        ),
      ),
    );
  }

  // ── AnimatedOpacity ──
  Widget _buildOpacityDemo() {
    return Center(
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 600),
        opacity: _isVisible ? 1.0 : 0.0,
        child: Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF11998E), Color(0xFF38EF7D)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF11998E).withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.visibility_rounded,
              color: Colors.white,
              size: 50,
            ),
          ),
        ),
      ),
    );
  }

  // ── AnimatedAlign ──
  Widget _buildAlignDemo() {
    return AnimatedAlign(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      alignment: _isMoved ? Alignment.bottomRight : Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFF093FB), Color(0xFFF5576C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFF5576C).withOpacity(0.4),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.swap_vert_rounded,
              color: Colors.white,
              size: 40,
            ),
          ),
        ),
      ),
    );
  }

  // ── AnimatedRotation ──
  Widget _buildRotationDemo() {
    return Center(
      child: AnimatedRotation(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        turns: _isRotated ? 0.5 : 0.0,
        child: Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFA709A), Color(0xFFFEE140)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFA709A).withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.rotate_right_rounded,
              color: Colors.white,
              size: 60,
            ),
          ),
        ),
      ),
    );
  }
}