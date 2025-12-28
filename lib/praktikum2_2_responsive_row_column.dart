import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Praktikum22Responsive extends StatefulWidget {
  const Praktikum22Responsive({super.key});

  @override
  State<Praktikum22Responsive> createState() => _Praktikum22ResponsiveState();
}

class _Praktikum22ResponsiveState extends State<Praktikum22Responsive> {
  int? _selectedBox;

  void _onBoxTap(int index) {
    setState(() {
      _selectedBox = _selectedBox == index ? null : index;
    });
    HapticFeedback.selectionClick();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Layout Adaptive',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Header Status Bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
            decoration: BoxDecoration(
              color: Colors.green[700],
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isMobile ? Icons.smartphone : Icons.laptop_mac,
                      color: Colors.white70,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      isMobile
                          ? 'Mobile View Active'
                          : 'Desktop/Tablet View Active',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  "Current Width: ${width.toInt()} px",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const Text(
                  "Flex Behavior Visualization",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Elemen di bawah akan berubah dari Column menjadi Row saat lebar layar melewati 600px.",
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
                const SizedBox(height: 30),

                // Responsive Container
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                  child: isMobile
                      ? Column(
                          key: const ValueKey('mobile_view'),
                          children: _buildBoxes(isMobile),
                        )
                      : Row(
                          key: const ValueKey('tablet_view'),
                          children: _buildBoxes(isMobile),
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildBoxes(bool isMobile) {
    final List<Map<String, dynamic>> boxes = [
      {
        'title': 'Analytics',
        'subtitle': 'Real-time data',
        'icon': Icons.analytics_rounded,
        'color': Colors.indigo,
        'val': '84%',
      },
      {
        'title': 'Security',
        'subtitle': 'System protected',
        'icon': Icons.shield_moon_rounded,
        'color': Colors.teal,
        'val': 'SAFE',
      },
    ];

    return List.generate(boxes.length, (index) {
      final box = boxes[index];
      final isSelected = _selectedBox == index;

      Widget card = Expanded(
        flex: isMobile
            ? 0
            : 1, // Jika mobile tidak perlu flex agar tidak overflow di Column
        child: GestureDetector(
          onTap: () => _onBoxTap(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: EdgeInsets.only(
              bottom: isMobile ? 16 : 0,
              right: !isMobile && index == 0 ? 12 : 0,
              left: !isMobile && index == 1 ? 12 : 0,
            ),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isSelected ? box['color'] : Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isSelected ? box['color'] : Colors.grey.shade200,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: isSelected
                      ? (box['color'] as Color).withOpacity(0.3)
                      : Colors.black.withOpacity(0.03),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  box['icon'],
                  size: 40,
                  color: isSelected ? Colors.white : box['color'],
                ),
                const SizedBox(height: 12),
                Text(
                  box['title'],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.black87,
                  ),
                ),
                Text(
                  box['subtitle'],
                  style: TextStyle(
                    fontSize: 12,
                    color: isSelected ? Colors.white70 : Colors.grey[500],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.white24
                        : (box['color'] as Color).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    box['val'],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : box['color'],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      // Jika mobile, bungkus dengan Sizedbox agar tidak memakan seluruh tinggi layar
      return isMobile ? SizedBox(width: double.infinity, child: card) : card;
    });
  }
}
