import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Scaffold(
        backgroundColor: Color(0xFFF2F3F7),
        body: SafeArea(child: TravelHome()),
      ),
    );
  }
}

class TravelHome extends StatelessWidget {
  const TravelHome({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double cardWidth = screenWidth * 0.92;
    final double scale = (screenWidth / 390).clamp(0.8, 1.2);

    return Center(
      child: SingleChildScrollView(
        child: Container(
          width: cardWidth,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header (yellow)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16 * scale, vertical: 12 * scale),
                decoration: const BoxDecoration(
                  color: Color(0xFFFFD54F),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 22 * scale,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, color: Colors.black54, size: 20 * scale),
                    ),
                    SizedBox(width: 12 * scale),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('YOUR NAME', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14 * scale)),
                          SizedBox(height: 2 * scale),
                          Text('youmail@gmail.com', style: TextStyle(fontSize: 12 * scale, color: Colors.black54)),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12 * scale, vertical: 8 * scale),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: const [
                          Text('POINT', style: TextStyle(fontSize: 10)),
                          SizedBox(height: 4),
                          Text('825', style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Banner
              Container(
                height: 160 * scale,
                margin: EdgeInsets.all(16 * scale),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF6A80FF), Color(0xFF6AD0FF)]),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 16 * scale,
                      top: 12 * scale,
                      bottom: 12 * scale,
                      child: Icon(Icons.landscape, size: 96 * scale, color: Colors.white24),
                    ),
                    Positioned(
                      right: 16 * scale,
                      top: 20 * scale,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Get', style: TextStyle(color: Colors.white, fontSize: 20 * scale, fontWeight: FontWeight.bold)),
                          SizedBox(height: 4 * scale),
                          Text('20%\\nOFF', style: TextStyle(color: Colors.white, fontSize: 28 * scale, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 8 * scale,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(width: 8 * scale, height: 8 * scale, decoration: BoxDecoration(color: Colors.white70, shape: BoxShape.circle)),
                          SizedBox(width: 6 * scale),
                          Container(width: 6 * scale, height: 6 * scale, decoration: BoxDecoration(color: Colors.white38, shape: BoxShape.circle)),
                          SizedBox(width: 6 * scale),
                          Container(width: 6 * scale, height: 6 * scale, decoration: BoxDecoration(color: Colors.white38, shape: BoxShape.circle)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Grid of icons
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12 * scale, vertical: 8 * scale),
                child: GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,
                  crossAxisSpacing: 12 * scale,
                  mainAxisSpacing: 12 * scale,
                  childAspectRatio: 0.9,
                  children: buildGridItems(scale),
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> buildGridItems([double scale = 1.0]) {
    final items = [
      {'icon': Icons.flight, 'label': 'Flights', 'color': Color(0xFF56CCF2)},
      {'icon': Icons.location_on, 'label': 'Destinations', 'color': Color(0xFFFFC107)},
      {'icon': Icons.home_work, 'label': 'Hotels', 'color': Color(0xFF4CAF50)},
      {'icon': Icons.directions_car, 'label': 'Car Rentals', 'color': Color(0xFFFF6B6B)},
      {'icon': Icons.train, 'label': 'Trains', 'color': Color(0xFF6C5CE7)},
      {'icon': Icons.restaurant, 'label': 'Culinary', 'color': Color(0xFFFF8A65)},
      {'icon': Icons.security, 'label': 'Insurance', 'color': Color(0xFF00B894)},
      {'icon': Icons.card_giftcard, 'label': 'Coupons', 'color': Color(0xFF2D98DA)},
      {'icon': Icons.event, 'label': 'Events', 'color': Color(0xFF2F9C5A)},
    ];

    return items.map((it) {
      final double boxSize = 62 * scale;
      final double iconSize = 30 * scale;
      final double fontSize = 12 * scale;

      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: boxSize,
            height: boxSize,
            decoration: BoxDecoration(
              color: (it['color'] as Color).withOpacity(0.95),
              borderRadius: BorderRadius.circular(12 * scale),
            ),
            child: Icon(it['icon'] as IconData, color: Colors.white, size: iconSize),
          ),
          SizedBox(height: 8 * scale),
          Text(it['label'] as String, textAlign: TextAlign.center, style: TextStyle(fontSize: fontSize)),
        ],
      );
    }).toList();
  }
}
