import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lana Del Rey Info Card',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF8E8D8),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFFC19A6B),
          secondary: Color(0xFFE3C8A8),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            fontFamily: 'Playfair',
            color: Color(0xFF4B3C2A),
            fontSize: 16,
            height: 1.6,
          ),
          titleLarge: TextStyle(
            fontFamily: 'Playfair',
            fontWeight: FontWeight.bold,
            color: Color(0xFF3E2F20),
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
        backgroundColor: const Color(0xFFEED7B8),
        elevation: 2,
        shadowColor: Colors.brown.withValues(alpha: 0.2),
        title: const Text(
          "Lana Del Rey Info",
          style: TextStyle(
            fontFamily: 'Playfair',
            color: Color(0xFF4B3C2A),
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFF3E2CC),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.brown.withValues(alpha: 0.25),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFF7E5CC),
                Color(0xFFF2D9B6),
              ],
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // === IMAGE ===
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'assets/ldr.jpg',
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),

              // === TITLE ===
              Text(
                'Lana Del Rey',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 26,
                      letterSpacing: 0.5,
                    ),
              ),
              const SizedBox(height: 12),

              // === DESCRIPTION (in Indonesian) ===
              const Text(
                'Lana Del Rey, bernama asli Elizabeth Woolridge Grant, adalah seorang penyanyi '
                'dan penulis lagu asal Amerika Serikat. Ia dikenal dengan gaya musiknya yang '
                'sinematik dan melankolis, sering mengangkat tema cinta, kerinduan, dan nostalgia. '
                'Setiap lagunya membawa nuansa elegan dengan sentuhan klasik dan lirik yang penuh emosi.',
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 20),

              // === HORIZONTAL LINE ===
              Container(
                width: 80,
                height: 2,
                color: const Color(0xFFBFA074),
              ),
              const SizedBox(height: 16),

              // === CARD INFO SECTION ===
              Card(
                color: const Color(0xFFEAD7BE),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 4,
                shadowColor: Colors.brown.withValues(alpha: 0.25),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      Column(
                        children: [
                          Icon(Icons.music_note, color: Color(0xFF7A5B3E)),
                          SizedBox(height: 4),
                          Text('Born to Die'),
                        ],
                      ),
                      Column(
                        children: [
                          Icon(Icons.album, color: Color(0xFF7A5B3E)),
                          SizedBox(height: 4),
                          Text('Ultraviolence'),
                        ],
                      ),
                      Column(
                        children: [
                          Icon(Icons.star, color: Color(0xFF7A5B3E)),
                          SizedBox(height: 4),
                          Text('Grammy Nominee'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // === QUOTE ===
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1E2D0),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.brown.withValues(alpha: 0.15),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Column(
                  children: [
                    Icon(Icons.format_quote, color: Color(0xFFB28C60)),
                    SizedBox(height: 6),
                    Text(
                      '"Temukan seseorang yang memiliki kebenaran yang sama indahnya dengan dirimu."',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Playfair',
                        fontStyle: FontStyle.italic,
                        fontSize: 15,
                        color: Color(0xFF5A4330),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}