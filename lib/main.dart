import 'package:flutter/material.dart';

void main() {
  runApp(const AlignmentExampleApp());
}

class AlignmentExampleApp extends StatefulWidget {
  const AlignmentExampleApp({super.key});

  @override
  State<AlignmentExampleApp> createState() => _AlignmentExampleAppState();
}

class _AlignmentExampleAppState extends State<AlignmentExampleApp> {
  int currentIndex = 0;

  final List<Map<String, dynamic>> examples = [
    {
      'title': 'MainAxisAlignment.center',
      'widget': buildRowExample(MainAxisAlignment.center),
    },
    {
      'title': 'MainAxisAlignment.spaceAround',
      'widget': buildRowExample(MainAxisAlignment.spaceAround),
    },
    {
      'title': 'MainAxisAlignment.spaceBetween',
      'widget': buildRowExample(MainAxisAlignment.spaceBetween),
    },
    {
      'title': 'MainAxisAlignment.spaceEvenly',
      'widget': buildRowExample(MainAxisAlignment.spaceEvenly),
    },
    {
      'title': 'MainAxisAlignment.start',
      'widget': buildRowExample(MainAxisAlignment.start),
    },
    {
      'title': 'MainAxisAlignment.end',
      'widget': buildRowExample(MainAxisAlignment.end),
    },
    {
      'title': 'CrossAxisAlignment.start',
      'widget': buildColumnExample(CrossAxisAlignment.start),
    },
    {
      'title': 'CrossAxisAlignment.end',
      'widget': buildColumnExample(CrossAxisAlignment.end),
    },
    {
      'title': 'CrossAxisAlignment.center',
      'widget': buildColumnExample(CrossAxisAlignment.center),
    },
    {
      'title': 'CrossAxisAlignment.stretch',
      'widget': buildColumnExample(CrossAxisAlignment.stretch),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final currentExample = examples[currentIndex];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'CAÑEDO',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          backgroundColor: Colors.green[700],
          centerTitle: true,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                currentExample['title'],
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                    child: currentExample['widget'],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton.icon(
                    onPressed: currentIndex > 0
                        ? () => setState(() => currentIndex--)
                        : null,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text("Previous"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 24),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: currentIndex < examples.length - 1
                        ? () => setState(() => currentIndex++)
                        : null,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text("Next"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 24),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Row Example Builder
  static Widget buildRowExample(MainAxisAlignment alignment) {
    return Container(
      key: ValueKey(alignment),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Row Example",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: alignment,
              children: const [
                _GreenBox(width: 90, height: 90, color: Colors.greenAccent),
                _GreenBox(width: 80, height: 80, color: Colors.lightGreen),
                _GreenBox(width: 70, height: 70, color: Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Column Example Builder
  static Widget buildColumnExample(CrossAxisAlignment alignment) {
    return Container(
      key: ValueKey(alignment),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Column Example",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Container(
            height: 300,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: alignment,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _GreenBox(width: 90, height: 90, color: Colors.greenAccent),
                _GreenBox(width: 80, height: 80, color: Colors.lightGreen),
                _GreenBox(width: 70, height: 70, color: Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Box Widget
class _GreenBox extends StatelessWidget {
  final double width;
  final double height;
  final Color color;

  const _GreenBox({
    required this.width,
    required this.height,
    required this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(2, 3),
          ),
        ],
      ),
    );
  }
}
