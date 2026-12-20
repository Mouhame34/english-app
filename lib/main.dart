import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const EnglishApp());
}

class EnglishApp extends StatelessWidget {
  const EnglishApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'English App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  void _goHome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [scheme.primary, scheme.primaryContainer],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.school_rounded, size: 88, color: scheme.onPrimary),
                const SizedBox(height: 20),
                Text(
                  'English App',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: scheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Text(
                    'by Yahiaoui Mohamed Abdelrahman',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 36),
                FilledButton.tonal(
                  onPressed: () => _goHome(context),
                  child: const Text('دخول للتطبيق'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class WordItem {
  final String en;
  final String ar;
  final String category;
  const WordItem(this.en, this.ar, this.category);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const List<WordItem> allWords = [
    // الفواكه والخضار
    WordItem('Apple', 'تفاح', 'فواكه وخضار'),
    WordItem('Banana', 'موز', 'فواكه وخضار'),
    WordItem('Orange', 'برتقال', 'فواكه وخضار'),
    WordItem('Strawberry', 'فراولة', 'فواكه وخضار'),
    WordItem('Grapes', 'عنب', 'فواكه وخضار'),
    WordItem('Watermelon', 'بطيخ', 'فواكه وخضار'),
    WordItem('Melon', 'شمام', 'فواكه وخضار'),
    WordItem('Pineapple', 'أناناس', 'فواكه وخضار'),
    WordItem('Mango', 'مانجو', 'فواكه وخضار'),
    WordItem('Peach', 'خوخ', 'فواكه وخضار'),
    WordItem('Pear', 'إجاص', 'فواكه وخضار'),
    WordItem('Cherry', 'كرز', 'فواكه وخضار'),
    WordItem('Lemon', 'ليمون', 'فواكه وخضار'),
    WordItem('Kiwi', 'كيوي', 'فواكه وخضار'),
    WordItem('Avocado', 'أفوكادو', 'فواكه وخضار'),
    WordItem('Coconut', 'جوز الهند', 'فواكه وخضار'),
    WordItem('Pomegranate', 'رمان', 'فواكه وخضار'),
    WordItem('Fig', 'تين', 'فواكه وخضار'),
    WordItem('Dates', 'تمر', 'فواكه وخضار'),
    WordItem('Plum', 'برقوق', 'فواكه وخضار'),
    WordItem('Apricot', 'مشمش', 'فواكه وخضار'),
    WordItem('Raspberry', 'توت العليق', 'فواكه وخضار'),
    WordItem('Blueberry', 'توت أزرق', 'فواكه وخضار'),
    WordItem('Potato', 'بطاطا', 'فواكه وخضار'),
    WordItem('Tomato', 'طماطم', 'فواكه وخضار'),
    WordItem('Onion', 'بصل', 'فواكه وخضار'),
    WordItem('Garlic', 'ثوم', 'فواكه وخضار'),
    WordItem('Carrot', 'جزر', 'فواكه وخضار'),
    WordItem('Cucumber', 'خيار', 'فواكه وخضار'),
    WordItem('Lettuce', 'خس', 'فواكه وخضار'),
    WordItem('Cabbage', 'ملفوف', 'فواكه وخضار'),
    WordItem('Pepper', 'فلفل', 'فواكه وخضار'),
    WordItem('Eggplant', 'باذنجان', 'فواكه وخضار'),
    WordItem('Zucchini', 'كوسة', 'فواكه وخضار'),
    WordItem('Pumpkin', 'يقطين', 'فواكه وخضار'),
    WordItem('Broccoli', 'بروكلي', 'فواكه وخضار'),
    WordItem('Cauliflower', 'قرنبيط', 'فواكه وخضار'),
    
