import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const LearnEnglishApp());
}

class LearnEnglishApp extends StatelessWidget {
  const LearnEnglishApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Learn English with Abdo',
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
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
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
                    'Learn English with Abdo',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: scheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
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

class PhraseItem {
  final String en;
  final String ar;
  final String tag;
  const PhraseItem(this.en, this.ar, this.tag);
}

class AppPhrases {
  static const List<PhraseItem> romanticPhrases = [
    PhraseItem("You're my favorite person.", 'أنت الشخص المفضل لدي.', 'تعبير يومي'),
    PhraseItem("I miss you more than words can say.", 'أشتاق إليك أكثر مما تصفه الكلمات.', 'شوق'),
    PhraseItem("You make every day brighter.", 'تجعل كل يوم أكثر إشراقاً.', 'امتنان'),
    PhraseItem("I'm so lucky to have you.", 'أنا محظوظ جداً بوجودك.', 'تقدير'),
    PhraseItem("You still give me butterflies.", 'ما زلت تجعل قلبي يخفق بشدة.', 'غزل'),
    PhraseItem("Home is wherever I'm with you.", 'الوطن هو حيثما كنت معك.', 'انتماء'),
    PhraseItem("I fall for you a little more every day.", 'أقع في حبك أكثر قليلاً كل يوم.', 'حب'),
    PhraseItem("You're my safe place.", 'أنت ملاذي الآمن.', 'أمان'),
    PhraseItem("Can I have this dance with you?", 'هل يمكنني مشاركتك هذه الرقصة؟', 'لحظة خاصة'),
    PhraseItem("I love the way you laugh.", 'أحب طريقتك في الضحك.', 'تفاصيل'),
    PhraseItem("In a sea of people, my eyes always search for you.", 'وسط حشد من الناس، عيناي تبحثان عنك دائماً.', 'شاعري'),
    PhraseItem("You're the best part of my day.", 'أنت أجمل جزء في يومي.', 'تعبير يومي'),
    PhraseItem("Forever sounds good with you.", 'الأبد يبدو جميلاً معك.', 'وعد'),
    PhraseItem("I just wanted to hear your voice.", 'أردت فقط أن أسمع صوتك.', 'شوق'),
    PhraseItem("You mean the world to me.", 'أنت تعني لي العالم بأسره.', 'حب'),
  ];
}

class AppWords {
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

    // الملابس والأقمشة
    WordItem('Blouse', 'بلوزة', 'ملابس وأقمشة'),
    WordItem('Tunic', 'سترة طويلة', 'ملابس وأقمشة'),
    WordItem('Sweater', 'كنزة', 'ملابس وأقمشة'),
    WordItem('Cardigan', 'سترة صوفية مفتوحة', 'ملابس وأقمشة'),
    WordItem('Hoodie', 'سترة بغطاء رأس', 'ملابس وأقمشة'),
    WordItem('Sweatshirt', 'قميص رياضي', 'ملابس وأقمشة'),
    WordItem('Tracksuit', 'بدلة رياضية', 'ملابس وأقمشة'),
    WordItem('Leggings', 'سروال ضيق', 'ملابس وأقمشة'),
    WordItem('Trousers', 'بنطال', 'ملابس وأقمشة'),
    WordItem('Jeans', 'جينز', 'ملابس وأقمشة'),
    WordItem('Shorts', 'سروال قصير', 'ملابس وأقمشة'),
    WordItem('Skirt', 'تنورة', 'ملابس وأقمشة'),
    WordItem('Gown', 'ثوب سهرة', 'ملابس وأقمشة'),
    WordItem('Jumpsuit', 'بدلة قطعة واحدة', 'ملابس وأقمشة'),
    WordItem('Overalls', 'لباس عمل', 'ملابس وأقمشة'),
    WordItem('Waistcoat', 'سترة بلا أكمام', 'ملابس وأقمشة'),
    WordItem('Blazer', 'سترة رسمية', 'ملابس وأقمشة'),
    WordItem('Windbreaker', 'سترة واقية من الرياح', 'ملابس وأقمشة'),
    WordItem('Raincoat', 'معطف مطر', 'ملابس وأقمشة'),
    WordItem('Trench coat', 'معطف طويل', 'ملابس وأقمشة'),
    WordItem('Overcoat', 'معطف ثقيل', 'ملابس وأقمشة'),
    WordItem('Vest', 'صديري', 'ملابس وأقمشة'),
    WordItem('Pajamas', 'بيجامة', 'ملابس وأقمشة'),
    WordItem('Nightgown', 'ثوب نوم', 'ملابس وأقمشة'),
    WordItem('Bathrobe', 'رداء حمام', 'ملابس وأقمشة'),
    WordItem('Swimsuit', 'لباس سباحة', 'ملابس وأقمشة'),
    WordItem('Bikini', 'بيكيني', 'ملابس وأقمشة'),
    WordItem('Uniform', 'زي موحد', 'ملابس وأقمشة'),
    WordItem('Costume', 'زي تنكري', 'ملابس وأقمشة'),
    WordItem('Apron', 'مئزر', 'ملابس وأقمشة'),
    WordItem('Scarf', 'وشاح', 'ملابس وأقمشة'),
    WordItem('Shawl', 'شال', 'ملابس وأقمشة'),
    WordItem('Gloves', 'قفازات', 'ملابس وأقمشة'),
    WordItem('Mittens', 'قفازات صوفية', 'ملابس وأقمشة'),
    WordItem('Socks', 'جوارب', 'ملابس وأقمشة'),
    WordItem('Tights', 'جوارب طويلة', 'ملابس وأقمشة'),
    WordItem('Stockings', 'جوارب نسائية طويلة', 'ملابس وأقمشة'),
    WordItem('Sneakers', 'حذاء رياضي', 'ملابس وأقمشة'),
    WordItem('Boots', 'أحذية طويلة', 'ملابس وأقمشة'),
    WordItem('Sandals', 'صنادل', 'ملابس وأقمشة'),
    WordItem('Slippers', 'نعال منزلية', 'ملابس وأقمشة'),
    WordItem('Loafers', 'أحذية بدون أربطة', 'ملابس وأقمشة'),
    WordItem('Heels', 'أحذية بكعب', 'ملابس وأقمشة'),
    WordItem('Flats', 'أحذية مسطحة', 'ملابس وأقمشة'),
    WordItem('Flip-flops', 'شباشب', 'ملابس وأقمشة'),
    WordItem('Shoelaces', 'أربطة الحذاء', 'ملابس وأقمشة'),
    WordItem('Insoles', 'نعل داخلي', 'ملابس وأقمشة'),
    WordItem('Handbag', 'حقيبة يد', 'ملابس وأقمشة'),
    WordItem('Backpack', 'حقيبة ظهر', 'ملابس وأقمشة'),
    WordItem('Suitcase', 'حقيبة سفر', 'ملابس وأقمشة'),
    WordItem('Wallet', 'محفظة نقود', 'ملابس وأقمشة'),
    WordItem('Purse', 'محفظة نسائية', 'ملابس وأقمشة'),
    WordItem('Clutch', 'حقيبة سهرة صغيرة', 'ملابس وأقمشة'),
    WordItem('Tote bag', 'حقيبة كبيرة', 'ملابس وأقمشة'),
    WordItem('Briefcase', 'حقيبة أوراق', 'ملابس وأقمشة'),
    WordItem('Coin purse', 'محفظة نقود صغيرة', 'ملابس وأقمشة'),
    WordItem('Sunglasses', 'نظارات شمسية', 'ملابس وأقمشة'),
    WordItem('Eyeglasses', 'نظارات طبية', 'ملابس وأقمشة'),
    WordItem('Watchband', 'سوار الساعة', 'ملابس وأقمشة'),
    WordItem('Bracelet', 'سوار', 'ملابس وأقمشة'),
    WordItem('Necklace', 'عقد', 'ملابس وأقمشة'),
    WordItem('Pendant', 'قلادة متدلية', 'ملابس وأقمشة'),
    WordItem('Earrings', 'أقراط', 'ملابس وأقمشة'),
    WordItem('Ring', 'خاتم', 'ملابس وأقمشة'),
    WordItem('Brooch', 'بروش', 'ملابس وأقمشة'),
    WordItem('Hairpin', 'دبوس شعر', 'ملابس وأقمشة'),
    WordItem('Hairband', 'عصابة رأس', 'ملابس وأقمشة'),
    WordItem('Headband', 'طوق رأس', 'ملابس وأقمشة'),
    WordItem('Hairclip', 'مشبك شعر', 'ملابس وأقمشة'),
    WordItem('Hairbrush', 'فرشاة شعر', 'ملابس وأقمشة'),
    WordItem('Comb', 'مشط', 'ملابس وأقمشة'),
    WordItem('Scrunchie', 'ربطة شعر قماشية', 'ملابس وأقمشة'),
    WordItem('Tiara', 'تاج صغير', 'ملابس وأقمشة'),
    WordItem('Crown', 'تاج', 'ملابس وأقمشة'),
    WordItem('Veil', 'طرحة', 'ملابس وأقمشة'),
    WordItem('Beret', 'قبعة فرنسية', 'ملابس وأقمشة'),
    WordItem('Beanie', 'قبعة صوفية', 'ملابس وأقمشة'),
    WordItem('Cap', 'قبعة', 'ملابس وأقمشة'),
    WordItem('Fedora', 'قبعة فيدورا', 'ملابس وأقمشة'),
    WordItem('Helmet', 'خوذة', 'ملابس وأقمشة'),
    WordItem('Silk', 'حرير', 'ملابس وأقمشة'),
    WordItem('Cotton', 'قطن', 'ملابس وأقمشة'),
    WordItem('Wool', 'صوف', 'ملابس وأقمشة'),
    WordItem('Linen', 'كتان', 'ملابس وأقمشة'),
    WordItem('Leather', 'جلد', 'ملابس وأقمشة'),
    WordItem('Velvet', 'مخمل', 'ملابس وأقمشة'),
    WordItem('Satin', 'ساتان', 'ملابس وأقمشة'),
    WordItem('Denim', 'قماش الجينز', 'ملابس وأقمشة'),
    WordItem('Polyester', 'بوليستر', 'ملابس وأقمشة'),
    WordItem('Lace', 'دانتيل', 'ملابس وأقمشة'),
    WordItem('Fur', 'فرو', 'ملابس وأقمشة'),
    WordItem('Suede', 'جلد شمواه', 'ملابس وأقمشة'),
    WordItem('Nylon', 'نايلون', 'ملابس وأقمشة'),
    WordItem('Cashmere', 'كشمير', 'ملابس وأقمشة'),
    WordItem('Fabric', 'نسيج', 'ملابس وأقمشة'),
    WordItem('Pattern', 'نقشة', 'ملابس وأقمشة'),
    WordItem('Stripes', 'خطوط', 'ملابس وأقمشة'),
    WordItem('Polka dots', 'نقاط منقطة', 'ملابس وأقمشة'),
    WordItem('Embroidery', 'تطريز', 'ملابس وأقمشة'),
    WordItem('Zipper', 'سحاب الملابس', 'ملابس وأقمشة'),

    // جسم الإنسان
    WordItem('Forehead', 'جبهة', 'جسم الإنسان'),
    WordItem('Eyebrow', 'حاجب', 'جسم الإنسان'),
    WordItem('Eyelash', 'رمش', 'جسم الإنسان'),
    WordItem('Eyelid', 'جفن', 'جسم الإنسان'),
    WordItem('Pupil', 'حدقة العين', 'جسم الإنسان'),
    WordItem('Iris', 'قزحية العين', 'جسم الإنسان'),
    WordItem('Cheek', 'خد', 'جسم الإنسان'),
    WordItem('Chin', 'ذقن', '
