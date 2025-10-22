import 'package:flutter/material.dart';
import 'package:xoul/beranda.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Xnghan&Xoul',
      theme: ThemeData(
        primaryColor: const Color(0xFF7F00FF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7F00FF),
          primary: const Color(0xFF7F00FF),
          secondary: const Color(0xFF00B4DB),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F4FF),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: const Color(0xFF7F00FF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(25)),
            ),
            elevation: 4,
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('"Waste No Time!"'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('XNGHAN & XOUL.')),
              );
            },
          ),
        ],
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF7F00FF),
                Color(0xFF00B4DB),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 6,
        shadowColor: Colors.black.withOpacity(0.3),
      ),

      backgroundColor: const Color(0xFFF8F4FF),

      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'XNGHAN & XOUL',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A148C),
              ),
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SecondPage(),
                      ),
                    );
                  },
                  child: const Text('Join Us!'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00B4DB),
                    foregroundColor: Colors.white,
                    elevation: 4,
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Find Us!'),
                        content:
                            const Text('"Waste No Time" on Apple Music!'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Tutup'),
                          )
                        ],
                      ),
                    );
                  },
                  child: const Text('Find Us!'),
                ),
              ],
            ),

            const SizedBox(height: 24),

            Column(
              children: const [
                Text(
                  'Features idol Xnghan and back-up crew members: Kyohong and Yul.',
                  style: TextStyle(color: Colors.black54),
                ),
                Text(
                  'Made their debut on July 31st, 2025, with "Waste No Time."',
                  style: TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
