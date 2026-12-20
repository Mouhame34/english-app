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
      home: const HomeScreen(),
    );
  }
}

class WordItem {
  final String en;
  final String ar;
  final String example;
  const WordItem(this.en, this.ar, this.example);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<WordItem> words = const [
    WordItem('Consistent', 'مواظب / ثابت', 'Be consistent every day.'),
    WordItem('Improve', 'يحسّن / يتطوّر', 'Reading helps improve your English.'),
    WordItem('Decision', 'قرار', 'That was a smart decision.'),
    WordItem('Confident', 'واثق من نفسه', 'Speak slowly and feel confident.'),
    WordItem('Opportunity', 'فرصة', 'Do not miss this opportunity.'),
  ];

  int index = 0;
  bool showMeaning = false;
  final Set<int> learned = {};
  int quizScore = 0;
  int quizIndex = 0;
  String? quizFeedback;

  void _checkAnswer(String option) {
    final current = words[quizIndex];
    setState(() {
      if (option == current.ar) {
        quizScore++;
        quizFeedback = 'صحيح! ${current.en} = ${current.ar}';
      } else {
        quizFeedback = 'خطأ، الإجابة الصحيحة: ${current.ar}';
      }
      quizIndex = (quizIndex + 1) % words.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final item = words[index];
    final options = [
      item.ar,
      words[(index + 1) % words.length].ar,
      words[(index + 2) % words.length].ar,
    ]..sort();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('تعلّم الإنجليزية (${learned.length}/${words.length})'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.style), text: 'البطاقات'),
              Tab(icon: Icon(Icons.quiz), text: 'كويز'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Text(item.en, style: Theme.of(context).textTheme.headlineMedium),
                          const SizedBox(height: 12),
                          if (showMeaning) ...[
                            Text(item.ar, style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 8),
                            Text(item.example, textAlign: TextAlign.center),
                          ] else
                            const Text('اضغط إظهار المعنى لمراجعة الكلمة'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      FilledButton(
                        onPressed: () => setState(() => showMeaning = !showMeaning),
                        child: Text(showMeaning ? 'إخفاء المعنى' : 'إظهار المعنى'),
                      ),
                      OutlinedButton(
                        onPressed: () => setState(() => learned.add(index)),
                        child: const Text('حفظت الكلمة'),
                      ),
                      FilledButton.tonal(
                        onPressed: () => setState(() {
                          index = (index + 1) % words.length;
                          showMeaning = false;
                        }),
                        child: const Text('الكلمة التالية'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('النقاط: $quizScore', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 16),
                  Text('ما معنى كلمة: ${words[quizIndex].en}؟',
                      style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 20),
                  ...options.map(
                    (opt) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => _checkAnswer(opt),
                          child: Text(opt),
                        ),
                      ),
                    ),
                  ),
                  if (quizFeedback != null) ...[
                    const SizedBox(height: 12),
                    Text(quizFeedback!, style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
