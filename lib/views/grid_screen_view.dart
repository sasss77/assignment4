import 'package:flutter/material.dart';

class GridScreenView extends StatelessWidget {
  const GridScreenView({super.key});

  final List<Map<String, String>> _items = const [
    {'name': 'Mathematics', 'image': 'assets/images/math.jpg'},
    {'name': 'Science', 'image': 'assets/images/science.jpg'},
    {'name': 'English', 'image': 'assets/images/english.jpg'},
    {'name': 'History', 'image': 'assets/images/history.jpg'},
    {'name': 'Geography', 'image': 'assets/images/geography.jpg'},
    {'name': 'Computer', 'image': 'assets/images/computer.jpg'},
    {'name': 'Art', 'image': 'assets/images/art.jpg'},
    {'name': 'Music', 'image': 'assets/images/music.jpg'},
    {'name': 'Sports', 'image': 'assets/images/sports.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Subjects"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: _items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final item = _items[index];
            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              clipBehavior: Clip.antiAlias, // image respects card border radius
              child: Column(
                children: [
                  Expanded(
                    child: Image.asset(
                      item['image']!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(
                            Icons.broken_image_outlined,
                            color: Colors.grey,
                          ),
                        );
                      },
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    color: Colors.white,
                    child: Text(
                      item['name'] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
