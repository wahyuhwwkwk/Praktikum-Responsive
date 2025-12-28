import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ← INI SAJA YANG DITAMBAHKAN

class Praktikum21MediaQuery extends StatefulWidget {
  const Praktikum21MediaQuery({super.key});

  @override
  State<Praktikum21MediaQuery> createState() => _Praktikum21MediaQueryState();
}

class _Praktikum21MediaQueryState extends State<Praktikum21MediaQuery>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  String _selectedInfo = 'Lebar Layar';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.95,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final orientation = MediaQuery.of(context).orientation;
    final pixelRatio = MediaQuery.of(context).devicePixelRatio;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MediaQuery Explorer'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TweenAnimationBuilder(
                duration: const Duration(seconds: 2),
                tween: Tween<double>(begin: 0, end: 1),
                builder: (context, double value, child) {
                  return Transform.scale(
                    scale: 0.8 + (value * 0.2),
                    child: Opacity(
                      opacity: value,
                      child: Container(
                        padding: const EdgeInsets.all(30),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.3),
                              spreadRadius: 5,
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: Icon(
                          width < 600 ? Icons.phone_android : Icons.tablet_mac,
                          size: 80,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 30),
              _buildClickableInfoCard(
                'Lebar Layar',
                '${width.toInt()} px',
                Icons.width_full,
                Colors.blue,
                _selectedInfo == 'Lebar Layar',
              ),
              const SizedBox(height: 12),
              _buildClickableInfoCard(
                'Tinggi Layar',
                '${height.toInt()} px',
                Icons.height,
                Colors.green,
                _selectedInfo == 'Tinggi Layar',
              ),
              const SizedBox(height: 12),
              _buildClickableInfoCard(
                'Orientasi',
                orientation == Orientation.portrait ? 'Portrait' : 'Landscape',
                Icons.screen_rotation,
                Colors.orange,
                _selectedInfo == 'Orientasi',
              ),
              const SizedBox(height: 12),
              _buildClickableInfoCard(
                'Pixel Ratio',
                pixelRatio.toStringAsFixed(2),
                Icons.hd,
                Colors.purple,
                _selectedInfo == 'Pixel Ratio',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildClickableInfoCard(
    String label,
    String value,
    IconData icon,
    Color color,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedInfo = label;
        });
        HapticFeedback.lightImpact();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 3,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 16),
            Text(value),
          ],
        ),
      ),
    );
  }
}
