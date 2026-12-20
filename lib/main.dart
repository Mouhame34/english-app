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
      home: const HomeScreen(),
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
    WordItem('Spinach', 'سبانخ', 'فواكه وخضار'),
    WordItem('Peas', 'بازلاء', 'فواكه وخضار'),
    WordItem('Beans', 'فاصوليا', 'فواكه وخضار'),
    WordItem('Corn', 'ذرة', 'فواكه وخضار'),
    WordItem('Mushroom', 'فطر', 'فواكه وخضار'),
    WordItem('Radish', 'فجل', 'فواكه وخضار'),
    WordItem('Beetroot', 'شمندر', 'فواكه وخضار'),
    WordItem('Parsley', 'بقدونس', 'فواكه وخضار'),
    WordItem('Celery', 'كرفس', 'فواكه وخضار'),

    // الطعام والمشروبات
    WordItem('Food', 'طعام', 'طعام ومشروبات'),
    WordItem('Bread', 'خبز', 'طعام ومشروبات'),
    WordItem('Rice', 'أرز', 'طعام ومشروبات'),
    WordItem('Pasta', 'معكرونة', 'طعام ومشروبات'),
    WordItem('Pizza', 'بيتزا', 'طعام ومشروبات'),
    WordItem('Burger', 'برغر', 'طعام ومشروبات'),
    WordItem('Sandwich', 'شطيرة', 'طعام ومشروبات'),
    WordItem('Hot dog', 'نقانق بالخبز', 'طعام ومشروبات'),
    WordItem('French fries', 'بطاطا مقلية', 'طعام ومشروبات'),
    WordItem('Chicken', 'دجاج', 'طعام ومشروبات'),
    WordItem('Meat', 'لحم', 'طعام ومشروبات'),
    WordItem('Fish', 'سمك', 'طعام ومشروبات'),
    WordItem('Eggs', 'بيض', 'طعام ومشروبات'),
    WordItem('Soup', 'حساء', 'طعام ومشروبات'),
    WordItem('Salad', 'سلطة', 'طعام ومشروبات'),
    WordItem('Cheese', 'جبن', 'طعام ومشروبات'),
    WordItem('Butter', 'زبدة', 'طعام ومشروبات'),
    WordItem('Olives', 'زيتون', 'طعام ومشروبات'),
    WordItem('Couscous', 'كسكس', 'طعام ومشروبات'),
    WordItem('Tacos', 'تاكوس', 'طعام ومشروبات'),
    WordItem('Lasagna', 'لازانيا', 'طعام ومشروبات'),
    WordItem('Steak', 'شريحة لحم', 'طعام ومشروبات'),
    WordItem('Sausage', 'نقانق', 'طعام ومشروبات'),
    WordItem('Shrimp', 'روبيان', 'طعام ومشروبات'),
    WordItem('Tuna', 'تونة', 'طعام ومشروبات'),
    WordItem('Water', 'ماء', 'طعام ومشروبات'),
    WordItem('Milk', 'حليب', 'طعام ومشروبات'),
    WordItem('Juice', 'عصير', 'طعام ومشروبات'),
    WordItem('Orange juice', 'عصير البرتقال', 'طعام ومشروبات'),
    WordItem('Apple juice', 'عصير التفاح', 'طعام ومشروبات'),
    WordItem('Tea', 'شاي', 'طعام ومشروبات'),
    WordItem('Coffee', 'قهوة', 'طعام ومشروبات'),
    WordItem('Hot chocolate', 'شوكولاتة ساخنة', 'طعام ومشروبات'),
    WordItem('Lemonade', 'عصير الليمون', 'طعام ومشروبات'),
    WordItem('Smoothie', 'عصير مخفوق', 'طعام ومشروبات'),
    WordItem('Milkshake', 'مخفوق الحليب', 'طعام ومشروبات'),
    WordItem('Soda', 'مشروب غازي', 'طعام ومشروبات'),
    WordItem('Iced tea', 'شاي مثلج', 'طعام ومشروبات'),
    WordItem('Mint tea', 'شاي بالنعناع', 'طعام ومشروبات'),
    WordItem('Salt', 'ملح', 'طعام ومشروبات'),
    WordItem('Sugar', 'سكر', 'طعام ومشروبات'),
    WordItem('Flour', 'دقيق', 'طعام ومشروبات'),
    WordItem('Oil', 'زيت', 'طعام ومشروبات'),
    WordItem('Vinegar', 'خل', 'طعام ومشروبات'),
    WordItem('Spices', 'توابل', 'طعام ومشروبات'),
    WordItem('Black pepper', 'فلفل أسود', 'طعام ومشروبات'),
    WordItem('Cinnamon', 'قرفة', 'طعام ومشروبات'),
    WordItem('Vanilla', 'فانيليا', 'طعام ومشروبات'),
    WordItem('Yeast', 'خميرة', 'طعام ومشروبات'),
    WordItem('Cream', 'كريمة', 'طعام ومشروبات'),
    WordItem('Yogurt', 'زبادي', 'طعام ومشروبات'),
    WordItem('Cornstarch', 'نشا الذرة', 'طعام ومشروبات'),
    WordItem('Cocoa', 'كاكاو', 'طعام ومشروبات'),
    WordItem('Meatballs', 'كرات اللحم', 'طعام ومشروبات'),
    WordItem('Roast chicken', 'دجاج مشوي', 'طعام ومشروبات'),
    WordItem('Grilled fish', 'سمك مشوي', 'طعام ومشروبات'),
    WordItem('Fried chicken', 'دجاج مقلي', 'طعام ومشروبات'),
    WordItem('Mashed potatoes', 'بطاطا مهروسة', 'طعام ومشروبات'),
    WordItem('Omelette', 'عجة البيض', 'طعام ومشروبات'),
    WordItem('Scrambled eggs', 'بيض مخفوق', 'طعام ومشروبات'),
    WordItem('Boiled eggs', 'بيض مسلوق', 'طعام ومشروبات'),
    WordItem('Pancakes', 'فطائر', 'طعام ومشروبات'),
    WordItem('Dumplings', 'عجائن محشوة', 'طعام ومشروبات'),
    WordItem('Noodles', 'نودلز', 'طعام ومشروبات'),
    WordItem('Spaghetti', 'سباغيتي', 'طعام ومشروبات'),
    WordItem('Kebab', 'كباب', 'طعام ومشروبات'),
    WordItem('Shawarma', 'شاورما', 'طعام ومشروبات'),
    WordItem('Falafel', 'فلافل', 'طعام ومشروبات'),
    WordItem('Stuffed peppers', 'فلفل محشي', 'طعام ومشروبات'),
    WordItem('Stuffed vegetables', 'خضروات محشية', 'طعام ومشروبات'),
    WordItem('Pie', 'فطيرة', 'طعام ومشروبات'),
    WordItem('Quiche', 'تارت مالح', 'طعام ومشروبات'),
    WordItem('Baguette', 'خبز فرنسي', 'طعام ومشروبات'),
    WordItem('Toast', 'خبز محمص', 'طعام ومشروبات'),
    WordItem('Bagel', 'خبز دائري', 'طعام ومشروبات'),
    WordItem('Bun', 'خبزة صغيرة', 'طعام ومشروبات'),
    WordItem('Pretzel', 'بريتزل', 'طعام ومشروبات'),
    WordItem('Scone', 'كعكة سكون', 'طعام ومشروبات'),
    WordItem('Puff pastry', 'عجينة مورقة', 'طعام ومشروبات'),
    WordItem('Flatbread', 'خبز مسطح', 'طعام ومشروبات'),
    WordItem('Pita bread', 'خبز عربي', 'طعام ومشروبات'),
    WordItem('Garlic bread', 'خبز بالثوم', 'طعام ومشروبات'),
    WordItem('Bread roll', 'لفافة خبز', 'طعام ومشروبات'),
    WordItem('Breadstick', 'أصابع الخبز', 'طعام ومشروبات'),
    WordItem('Brioche', 'بريوش', 'طعام ومشروبات'),

    // الحلويات والمكسرات
    WordItem('Cake', 'كعكة', 'حلويات ومكسرات'),
    WordItem('Chocolate', 'شوكولاتة', 'حلويات ومكسرات'),
    WordItem('Ice cream', 'مثلجات', 'حلويات ومكسرات'),
    WordItem('Candy', 'حلوى', 'حلويات ومكسرات'),
    WordItem('Cookie', 'بسكويت', 'حلويات ومكسرات'),
    WordItem('Biscuit', 'بسكويت', 'حلويات ومكسرات'),
    WordItem('Donut', 'دونات', 'حلويات ومكسرات'),
    WordItem('Cupcake', 'كعكة صغيرة', 'حلويات ومكسرات'),
    WordItem('Pancake', 'فطيرة', 'حلويات ومكسرات'),
    WordItem('Waffle', 'وافل', 'حلويات ومكسرات'),
    WordItem('Pudding', 'مهلبية', 'حلويات ومكسرات'),
    WordItem('Cheesecake', 'كعكة الجبن', 'حلويات ومكسرات'),
    WordItem('Brownie', 'براوني', 'حلويات ومكسرات'),
    WordItem('Croissant', 'كرواسون', 'حلويات ومكسرات'),
    WordItem('Muffin', 'مافن', 'حلويات ومكسرات'),
    WordItem('Honey', 'عسل', 'حلويات ومكسرات'),
    WordItem('Jam', 'مربى', 'حلويات ومكسرات'),
    WordItem('Caramel', 'كراميل', 'حلويات ومكسرات'),
    WordItem('Popcorn', 'فشار', 'حلويات ومكسرات'),
    WordItem('Jelly', 'جيلي', 'حلويات ومكسرات'),
    WordItem('Dark chocolate', 'شوكولاتة داكنة', 'حلويات ومكسرات'),
    WordItem('White chocolate', 'شوكولاتة بيضاء', 'حلويات ومكسرات'),
    WordItem('Milk chocolate', 'شوكولاتة بالحليب', 'حلويات ومكسرات'),
    WordItem('Marshmallow', 'حلوى المارشميلو', 'حلويات ومكسرات'),
    WordItem('Lollipop', 'مصاصة', 'حلويات ومكسرات'),
    WordItem('Gummy bears', 'حلوى الدببة', 'حلويات ومكسرات'),
    WordItem('Chewing gum', 'علكة', 'حلويات ومكسرات'),
    WordItem('Toffee', 'حلوى التوفي', 'حلويات ومكسرات'),
    WordItem('Fudge', 'حلوى الفدج', 'حلويات ومكسرات'),
    WordItem('Macarons', 'ماكارون', 'حلويات ومكسرات'),
    WordItem('Tiramisu', 'تيراميسو', 'حلويات ومكسرات'),
    WordItem('Fruit tart', 'تارت الفواكه', 'حلويات ومكسرات'),
    WordItem('Chocolate cake', 'كعكة الشوكولاتة', 'حلويات ومكسرات'),
    WordItem('Caramel cake', 'كعكة الكراميل', 'حلويات ومكسرات'),
    WordItem('Vanilla cake', 'كعكة الفانيليا', 'حلويات ومكسرات'),
    WordItem('Almond', 'لوز', 'حلويات ومكسرات'),
    WordItem('Peanut', 'فول سوداني', 'حلويات ومكسرات'),
    WordItem('Walnut', 'جوز', 'حلويات ومكسرات'),
    WordItem('Hazelnut', 'بندق', 'حلويات ومكسرات'),
    WordItem('Pistachio', 'فستق', 'حلويات ومكسرات'),
    WordItem('Cashew', 'كاجو', 'حلويات ومكسرات'),
    WordItem('Pecan', 'جوز البيكان', 'حلويات ومكسرات'),
    WordItem('Macadamia', 'مكاديميا', 'حلويات ومكسرات'),
    WordItem('Sunflower seeds', 'بذور دوار الشمس', 'حلويات ومكسرات'),
    WordItem('Pumpkin seeds', 'بذور اليقطين', 'حلويات ومكسرات'),
    WordItem('Sesame', 'سمسم', 'حلويات ومكسرات'),
    WordItem('Chia seeds', 'بذور الشيا', 'حلويات ومكسرات'),
    WordItem('Flax seeds', 'بذور الكتان', 'حلويات ومكسرات'),
    WordItem('Chestnut', 'كستناء', 'حلويات ومكسرات'),

    // المطعم والطعم
    WordItem('Restaurant', 'مطعم', 'مطعم وطعم'),
    WordItem('Menu', 'قائمة الطعام', 'مطعم وطعم'),
    WordItem('Waiter', 'نادل', 'مطعم وطعم'),
    WordItem('Waitress', 'نادلة', 'مطعم وطعم'),
    WordItem('Chef', 'طاهٍ', 'مطعم وطعم'),
    WordItem('Customer', 'زبون', 'مطعم وطعم'),
    WordItem('Table', 'طاولة', 'مطعم وطعم'),
    WordItem('Chair', 'كرسي', 'مطعم وطعم'),
    WordItem('Plate', 'طبق', 'مطعم وطعم'),
    WordItem('Bowl', 'وعاء', 'مطعم وطعم'),
    WordItem('Spoon', 'ملعقة', 'مطعم وطعم'),
    WordItem('Fork', 'شوكة', 'مطعم وطعم'),
    WordItem('Knife', 'سكين', 'مطعم وطعم'),
    WordItem('Glass', 'كأس', 'مطعم وطعم'),
    WordItem('Napkin', 'منديل', 'مطعم وطعم'),
    WordItem('Bill', 'الفاتورة', 'مطعم وطعم'),
    WordItem('Order', 'طلب', 'مطعم وطعم'),
    WordItem('Breakfast', 'فطور', 'مطعم وطعم'),
    WordItem('Lunch', 'غداء', 'مطعم وطعم'),
    WordItem('Dinner', 'عشاء', 'مطعم وطعم'),
    WordItem('Dessert', 'تحلية', 'مطعم وطعم'),
    WordItem('Snack', 'وجبة خفيفة', 'مطعم وطعم'),
    WordItem('Hungry', 'جائع', 'مطعم وطعم'),
    WordItem('Thirsty', 'عطشان', 'مطعم وطعم'),
    WordItem('Delicious', 'لذيذ', 'مطعم وطعم'),
    WordItem('Sweet', 'حلو', 'مطعم وطعم'),
    WordItem('Salty', 'مالح', 'مطعم وطعم'),
    WordItem('Spicy', 'حار', 'مطعم وطعم'),
    WordItem('Sour', 'حامض', 'مطعم وطعم'),
    WordItem('Bitter', 'مرّ', 'مطعم وطعم'),

    // الأفعال
    WordItem('Accept', 'يقبل', 'أفعال'),
    WordItem('Refuse', 'يرفض', 'أفعال'),
    WordItem('Allow', 'يسمح', 'أفعال'),
    WordItem('Prevent', 'يمنع', 'أفعال'),
    WordItem('Avoid', 'يتجنب', 'أفعال'),
    WordItem('Attend', 'يحضر', 'أفعال'),
    WordItem('Borrow', 'يستعير', 'أفعال'),
    WordItem('Lend', 'يقرض', 'أفعال'),
    WordItem('Require', 'يتطلب', 'أفعال'),
    WordItem('Offer', 'يعرض', 'أفعال'),
    WordItem('Suggest', 'يقترح', 'أفعال'),
    WordItem('Recommend', 'يوصي', 'أفعال'),
    WordItem('Admit', 'يعترف', 'أفعال'),
    WordItem('Deny', 'ينكر', 'أفعال'),
    WordItem('Complain', 'يشتكي', 'أفعال'),
    WordItem('Apologize', 'يعتذر', 'أفعال'),
    WordItem('Promise', 'يعد', 'أفعال'),
    WordItem('Warn', 'يحذر', 'أفعال'),
    WordItem('Remind', 'يذكّر', 'أفعال'),
    WordItem('Mention', 'يذكر', 'أفعال'),
    WordItem('Compare', 'يقارن', 'أفعال'),
    WordItem('Consider', 'يعتبر', 'أفعال'),
    WordItem('Recognize', 'يتعرف على', 'أفعال'),
    WordItem('Realize', 'يدرك', 'أفعال'),
    WordItem('Notice', 'يلاحظ', 'أفعال'),
    WordItem('Observe', 'يراقب', 'أفعال'),
    WordItem('Examine', 'يفحص', 'أفعال'),
    WordItem('Measure', 'يقيس', 'أفعال'),
    WordItem('Calculate', 'يحسب', 'أفعال'),
    WordItem('Estimate', 'يقدّر', 'أفعال'),
    WordItem('Repair', 'يصلح', 'أفعال'),
    WordItem('Replace', 'يستبدل', 'أفعال'),
    WordItem('Remove', 'يزيل', 'أفعال'),
    WordItem('Attach', 'يرفق', 'أفعال'),
    WordItem('Separate', 'يفصل', 'أفعال'),
    WordItem('Connect', 'يربط', 'أفعال'),
    WordItem('Divide', 'يقسم', 'أفعال'),
    WordItem('Combine', 'يدمج', 'أفعال'),
    WordItem('Arrange', 'يرتب', 'أفعال'),
    WordItem('Organize', 'ينظم', 'أفعال'),
    WordItem('Expand', 'يوسّع', 'أفعال'),
    WordItem('Reduce', 'يقلل', 'أفعال'),
    WordItem('Increase', 'يزيد', 'أفعال'),
    WordItem('Decrease', 'ينقص', 'أفعال'),
    WordItem('Continue', 'يستمر', 'أفعال'),
    WordItem('Interrupt', 'يقاطع', 'أفعال'),
    WordItem('Complete', 'يكمل', 'أفعال'),
    WordItem('Postpone', 'يؤجل', 'أفعال'),
    WordItem('Cancel', 'يلغي', 'أفعال'),
    WordItem('Prepare', 'يحضّر', 'أفعال'),
    WordItem('Deliver', 'يسلّم', 'أفعال'),
    WordItem('Collect', 'يجمع', 'أفعال'),
    WordItem('Distribute', 'يوزع', 'أفعال'),
    WordItem('Gather', 'يجمع', 'أفعال'),
    WordItem('Search', 'يبحث', 'أفعال'),
    WordItem('Discover', 'يكتشف', 'أفعال'),
    WordItem('Invent', 'يخترع', 'أفعال'),
    WordItem('Design', 'يصمم', 'أفعال'),
    WordItem('Produce', 'ينتج', 'أفعال'),
    WordItem('Manufacture', 'يصنّع', 'أفعال'),

    // الصفات والظروف
    WordItem('Above', 'فوق', 'صفات وظروف'),
    WordItem('Below', 'أسفل', 'صفات وظروف'),
    WordItem('Across', 'عبر', 'صفات وظروف'),
    WordItem('Through', 'من خلال', 'صفات وظروف'),
    WordItem('Between', 'بين', 'صفات وظروف'),
    WordItem('Behind', 'خلف', 'صفات وظروف'),
    WordItem('Beside', 'بجانب', 'صفات وظروف'),
    WordItem('Beyond', 'وراء', 'صفات وظروف'),
    WordItem('Within', 'داخل', 'صفات وظروف'),
    WordItem('Outside', 'الخارج', 'صفات وظروف'),
    WordItem('Inside', 'الداخل', 'صفات وظروف'),
    WordItem('Around', 'حول', 'صفات وظروف'),
    WordItem('Towards', 'نحو', 'صفات وظروف'),
    WordItem('Against', 'ضد', 'صفات وظروف'),
    WordItem('Among', 'بين مجموعة', 'صفات وظروف'),
    WordItem('During', 'أثناء', 'صفات وظروف'),
    WordItem('Beforehand', 'مسبقاً', 'صفات وظروف'),
    WordItem('Afterwards', 'بعد ذلك', 'صفات وظروف'),
    WordItem('Meanwhile', 'في هذه الأثناء', 'صفات وظروف'),
    WordItem('Eventually', 'في نهاية المطاف', 'صفات وظروف'),
    WordItem('Rarely', 'نادراً', 'صفات وظروف'),
    WordItem('Frequently', 'بشكل متكرر', 'صفات وظروف'),
    WordItem('Immediately', 'فوراً', 'صفات وظروف'),
    WordItem('Gradually', 'تدريجياً', 'صفات وظروف'),
    WordItem('Clearly', 'بوضوح', 'صفات وظروف'),
    WordItem('Carefully', 'بحذر', 'صفات وظروف'),
    WordItem('Quietly', 'بهدوء', 'صفات وظروف'),
    WordItem('Loudly', 'بصوت مرتفع', 'صفات وظروف'),
    WordItem('Exactly', 'بالضبط', 'صفات وظروف'),
    WordItem('Nearly', 'تقريباً', 'صفات وظروف'),
    WordItem('Entirely', 'كلياً', 'صفات وظروف'),
    WordItem('Completely', 'تماماً', 'صفات وظروف'),
    WordItem('Obviously', 'من الواضح', 'صفات وظروف'),
    WordItem('Certainly', 'بالتأكيد', 'صفات وظروف'),
    WordItem('Fortunately', 'لحسن الحظ', 'صفات وظروف'),
    WordItem('Unfortunately', 'لسوء الحظ', 'صفات وظروف'),
    WordItem('Seriously', 'بجدية', 'صفات وظروف'),
    WordItem('Suddenly', 'فجأة', 'صفات وظروف'),
    WordItem('Recently', 'مؤخراً', 'صفات وظروف'),
    WordItem('Previously', 'سابقاً', 'صفات وظروف'),
    WordItem('Ancient', 'قديم جداً', 'صفات وظروف'),
    WordItem('Modern', 'حديث', 'صفات وظروف'),
    WordItem('Medieval', 'من العصور الوسطى', 'صفات وظروف'),
    WordItem('Contemporary', 'معاصر', 'صفات وظروف'),
    WordItem('Temporary', 'مؤقت', 'صفات وظروف'),
    WordItem('Permanent', 'دائم', 'صفات وظروف'),
    WordItem('Ordinary', 'عادي', 'صفات وظروف'),
    WordItem('Extraordinary', 'استثنائي', 'صفات وظروف'),
    WordItem('Unique', 'فريد', 'صفات وظروف'),
    WordItem('Common', 'شائع', 'صفات وظروف'),
    WordItem('Unusual', 'غير مألوف', 'صفات وظروف'),
    WordItem('Familiar', 'مألوف', 'صفات وظروف'),
    WordItem('Strange', 'غريب', 'صفات وظروف'),
    WordItem('Rare', 'نادر', 'صفات وظروف'),
    WordItem('Precious', 'ثمين', 'صفات وظروف'),
    WordItem('Valuable', 'ذو قيمة', 'صفات وظروف'),
    WordItem('Worthless', 'عديم القيمة', 'صفات وظروف'),
    WordItem('Fragile', 'هش', 'صفات وظروف'),
    WordItem('Solid', 'صلب', 'صفات وظروف'),
    WordItem('Hollow', 'مجوف', 'صفات وظروف'),
    WordItem('Smooth', 'ناعم', 'صفات وظروف'),
    WordItem('Rough', 'خشن', 'صفات وظروف'),
    WordItem('Sharp', 'حاد', 'صفات وظروف'),
    WordItem('Blunt', 'غير حاد', 'صفات وظروف'),
    WordItem('Flexible', 'مرن', 'صفات وظروف'),
    WordItem('Rigid', 'جامد', 'صفات وظروف'),
    WordItem('Thick', 'سميك', 'صفات وظروف'),
    WordItem('Thin', 'رقيق', 'صفات وظروف'),
    WordItem('Narrow', 'ضيق', 'صفات وظروف'),
    WordItem('Broad', 'عريض', 'صفات وظروف'),
    WordItem('Shallow', 'ضحل', 'صفات وظروف'),
    WordItem('Deep', 'عميق', 'صفات وظروف'),
    WordItem('Steep', 'شديد الانحدار', 'صفات وظروف'),
    WordItem('Flat', 'مسطح', 'صفات وظروف'),
    WordItem('Curved', 'منحني', 'صفات وظروف'),
    WordItem('Straight', 'مستقيم', 'صفات وظروف'),
    WordItem('Circular', 'دائري', 'صفات وظروف'),
    WordItem('Square', 'مربع', 'صفات وظروف'),
    WordItem('Rectangular', 'مستطيل', 'صفات وظروف'),
    WordItem('Vertical', 'عمودي', 'صفات وظروف'),
    WordItem('Horizontal', 'أفقي', 'صفات وظروف'),
    WordItem('Massive', 'ضخم', 'صفات وظروف'),
    WordItem('Tiny', 'صغير جداً', 'صفات وظروف'),
    WordItem('Enormous', 'هائل', 'صفات وظروف'),
    WordItem('Miniature', 'مصغر', 'صفات وظروف'),
    WordItem('Gigantic', 'عملاق', 'صفات وظروف'),
    WordItem('Moderate', 'معتدل', 'صفات وظروف'),
    WordItem('Extreme', 'متطرف', 'صفات وظروف'),
    WordItem('Mild', 'خفيف', 'صفات وظروف'),
    WordItem('Severe', 'شديد', 'صفات وظروف'),
    WordItem('Moist', 'رطب', 'صفات وظروف'),
    WordItem('Damp', 'مبتل قليلاً', 'صفات وظروف'),
    WordItem('Dryness', 'جفاف', 'صفات وظروف'),
    WordItem('Humid', 'رطب الجو', 'صفات وظروف'),
    WordItem('Freezing', 'شديد البرودة', 'صفات وظروف'),
    WordItem('Boiling', 'شديد السخونة', 'صفات وظروف'),
    WordItem('Breezy', 'كثير النسيم', 'صفات وظروف'),
    WordItem('Foggy', 'ضبابي', 'صفات وظروف'),
    WordItem('Cloudy', 'غائم', 'صفات وظروف'),
    WordItem('Stormy', 'عاصف', 'صفات وظروف'),

    // الطبيعة والطقس
    WordItem('Sunny', 'مشمس', 'طبيعة وطقس'),
    WordItem('Rainy', 'ممطر', 'طبيعة وطقس'),
    WordItem('Snowy', 'مثلج', 'طبيعة وطقس'),
    WordItem('Icy', 'جليدي', 'طبيعة وطقس'),
    WordItem('Thunder', 'رعد', 'طبيعة وطقس'),
    WordItem('Lightning', 'برق', 'طبيعة وطقس'),
    WordItem('Breeze', 'نسيم', 'طبيعة وطقس'),
    WordItem('Hurricane', 'إعصار', 'طبيعة وطقس'),
    WordItem('Drought', 'جفاف', 'طبيعة وطقس'),
    WordItem('Flood', 'فيضان', 'طبيعة وطقس'),
    WordItem('Earthquake', 'زلزال', 'طبيعة وطقس'),
    WordItem('Volcano', 'بركان', 'طبيعة وطقس'),
    WordItem('Mountain', 'جبل', 'طبيعة وطقس'),
    WordItem('Valley', 'وادٍ', 'طبيعة وطقس'),
    WordItem('Plateau', 'هضبة', 'طبيعة وطقس'),
    WordItem('Cliff', 'جرف', 'طبيعة وطقس'),
    WordItem('Cave', 'كهف', 'طبيعة وطقس'),
    WordItem('Desert', 'صحراء', 'طبيعة وطقس'),
    WordItem('Island', 'جزيرة', 'طبيعة وطقس'),
    WordItem('Peninsula', 'شبه جزيرة', 'طبيعة وطقس'),
    WordItem('Coastline', 'خط الساحل', 'طبيعة وطقس'),
    WordItem('Shore', 'شاطئ', 'طبيعة وطقس'),
    WordItem('Waterfall', 'شلال', 'طبيعة وطقس'),
    WordItem('Stream', 'جدول مائي', 'طبيعة وطقس'),
    WordItem('Riverbank', 'ضفة النهر', 'طبيعة وطقس'),
    WordItem('Ocean', 'محيط', 'طبيعة وطقس'),
    WordItem('Lake', 'بحيرة', 'طبيعة وطقس'),
    WordItem('Pond', 'بركة', 'طبيعة وطقس'),
    WordItem('Forest', 'غابة', 'طبيعة وطقس'),
    WordItem('Jungle', 'أدغال', 'طبيعة وطقس'),
    WordItem('Meadow', 'مرج', 'طبيعة وطقس'),
    WordItem('Prairie', 'سهول عشبية', 'طبيعة وطقس'),
    WordItem('Swamp', 'مستنقع', 'طبيعة وطقس'),
    WordItem('Marsh', 'أرض سبخة', 'طبيعة وطقس'),
    WordItem('Glacier', 'نهر جليدي', 'طبيعة وطقس'),
    WordItem('Reef', 'شعاب مرجانية', 'طبيعة وطقس'),
    WordItem('Coral', 'مرجان', 'طبيعة وطقس'),
    WordItem('Pebble', 'حصاة', 'طبيعة وطقس'),
    WordItem('Boulder', 'صخرة كبيرة', 'طبيعة وطقس'),
    WordItem('Soil', 'تربة', 'طبيعة وطقس'),

    // المنزل والبناء
    WordItem('Apartment', 'شقة', 'منزل وبناء'),
    WordItem('Mansion', 'قصر سكني', 'منزل وبناء'),
    WordItem('Cottage', 'كوخ', 'منزل وبناء'),
    WordItem('Villa', 'فيلا', 'منزل وبناء'),
    WordItem('Basement', 'قبو', 'منزل وبناء'),
    WordItem('Attic', 'علية', 'منزل وبناء'),
    WordItem('Balcony', 'شرفة', 'منزل وبناء'),
    WordItem('Terrace', 'مصطبة', 'منزل وبناء'),
    WordItem('Corridor', 'ممر', 'منزل وبناء'),
    WordItem('Staircase', 'درج', 'منزل وبناء'),
    WordItem('Elevator', 'مصعد', 'منزل وبناء'),
    WordItem('Entrance', 'مدخل', 'منزل وبناء'),
    WordItem('Exit', 'مخرج', 'منزل وبناء'),
    WordItem('Ceiling', 'سقف داخلي', 'منزل وبناء'),
    WordItem('Roof', 'سطح المنزل', 'منزل وبناء'),
    WordItem('Floor', 'أرضية', 'منزل وبناء'),
    WordItem('Wall', 'جدار', 'منزل وبناء'),
    WordItem('Fence', 'سياج', 'منزل وبناء'),
    WordItem('Gate', 'بوابة', 'منزل وبناء'),
    WordItem('Chimney', 'مدخنة', 'منزل وبناء'),
    WordItem('Fireplace', 'مدفأة', 'منزل وبناء'),
    WordItem('Curtain', 'ستارة', 'منزل وبناء'),
    WordItem('Carpet', 'سجادة', 'منزل وبناء'),
    WordItem('Mattress', 'فراش', 'منزل وبناء'),
    WordItem('Pillowcase', 'غطاء الوسادة', 'منزل وبناء'),
    WordItem('Blanket', 'بطانية', 'منزل وبناء'),
    WordItem('Wardrobe', 'خزانة ملابس', 'منزل وبناء'),
    WordItem('Drawer', 'درج خزانة', 'منزل وبناء'),
    WordItem('Shelf', 'رف', 'منزل وبناء'),
    WordItem('Mirror', 'مرآة', 'منزل وبناء'),
    WordItem('Lampshade', 'غطاء المصباح', 'منزل وبناء'),
    WordItem('Chandelier', 'ثريا', 'منزل وبناء'),
    WordItem('Socket', 'مقبس كهربائي', 'منزل وبناء'),
    WordItem('Switch', 'مفتاح كهربائي', 'منزل وبناء'),
    WordItem('Plug', 'قابس', 'منزل وبناء'),
    WordItem('Refrigerator', 'ثلاجة', 'منزل وبناء'),
    WordItem('Freezer', 'مجمد', 'منزل وبناء'),
    WordItem('Dishwasher', 'غسالة الصحون', 'منزل وبناء'),
    WordItem('Microwave', 'ميكروويف', 'منزل وبناء'),
    WordItem('Oven', 'فرن', 'منزل وبناء'),
    WordItem('Kettle', 'غلاية', 'منزل وبناء'),
    WordItem('Toaster', 'محمصة خبز', 'منزل وبناء'),
    WordItem('Blender', 'خلاط', 'منزل وبناء'),
    WordItem('Vacuum cleaner', 'مكنسة كهربائية', 'منزل وبناء'),
    WordItem('Washing machine', 'غسالة', 'منزل وبناء'),
    WordItem('Dryer', 'مجفف', 'منزل وبناء'),
    WordItem('Iron', 'مكواة', 'منزل وبناء'),
    WordItem('Hanger', 'علاقة ملابس', 'منزل وبناء'),
    WordItem('Bucket', 'دلو', 'منزل وبناء'),
    WordItem('Broom', 'مكنسة', 'منزل وبناء'),
    WordItem('Mop', 'ممسحة', 'منزل وبناء'),
    WordItem('Dustpan', 'جاروف', 'منزل وبناء'),
    WordItem('Sponge', 'إسفنجة', 'منزل وبناء'),
    WordItem('Detergent', 'منظف', 'منزل وبناء'),
    WordItem('Bleach', 'مبيض', 'منزل وبناء'),
    WordItem('Laundry', 'غسيل الملابس', 'منزل وبناء'),
    WordItem('Ironing', 'كي الملابس', 'منزل وبناء'),
    WordItem('Cleaning', 'تنظيف', 'منزل وبناء'),
    WordItem('Plumbing', 'أعمال السباكة', 'منزل وبناء'),
    WordItem('Electricity', 'كهرباء', 'منزل وبناء'),
    WordItem('Furniture', 'أثاث', 'منزل وبناء'),
    WordItem('Decoration', 'زينة', 'منزل وبناء'),
    WordItem('Interior', 'داخلي', 'منزل وبناء'),
    WordItem('Exterior', 'خارجي', 'منزل وبناء'),
    WordItem('Household', 'منزلي', 'منزل وبناء'),
    WordItem('Property', 'عقار', 'منزل وبناء'),
    WordItem('Neighborhood', 'حي', 'منزل وبناء'),
    WordItem('Residence', 'مسكن', 'منزل وبناء'),
    WordItem('Household chores', 'أعمال منزلية', 'منزل وبناء'),
    WordItem('Rent', 'إيجار', 'منزل وبناء'),
    WordItem('Landlord', 'مالك العقار', 'منزل وبناء'),
    WordItem('Tenant', 'مستأجر', 'منزل وبناء'),
    WordItem('Keyhole', 'ثقب المفتاح', 'منزل وبناء'),
    WordItem('Doorknob', 'مقبض الباب', 'منزل وبناء'),
    WordItem('Doorbell', 'جرس الباب', 'منزل وبناء'),
    WordItem('Doorstep', 'عتبة الباب', 'منزل وبناء'),
    WordItem('Handrail', 'درابزين', 'منزل وبناء'),
    WordItem('Railing', 'حاجز', 'منزل وبناء'),
    WordItem('Garage', 'مرآب', 'منزل وبناء'),
    WordItem('Driveway', 'مدخل السيارات', 'منزل وبناء'),
    WordItem('Backyard', 'فناء خلفي', 'منزل وبناء'),
    WordItem('Front yard', 'ساحة أمامية', 'منزل وبناء'),
    WordItem('Garden hose', 'خرطوم الحديقة', 'منزل وبناء'),
    WordItem('Flowerpot', 'أصيص زهور', 'منزل وبناء'),
    WordItem('Lawn', 'عشب الحديقة', 'منزل وبناء'),
    WordItem('Hedge', 'سياج نباتي', 'منزل وبناء'),
    WordItem('Fountain', 'نافورة', 'منزل وبناء'),
    WordItem('Patio', 'فناء مرصوف', 'منزل وبناء'),
    WordItem('Pergola', 'عريشة', 'منزل وبناء'),
    WordItem('Shed', 'كوخ تخزين', 'منزل وبناء'),
    WordItem('Workshop', 'ورشة', 'منزل وبناء'),
    WordItem('Storage', 'تخزين', 'منزل وبناء'),
    WordItem('Warehouse', 'مستودع', 'منزل وبناء'),
    WordItem('Apartment building', 'مبنى شقق', 'منزل وبناء'),
    WordItem('Skyscraper', 'ناطحة سحاب', 'منزل وبناء'),
    WordItem('Construction', 'بناء', 'منزل وبناء'),
    WordItem('Architecture', 'هندسة معمارية', 'منزل وبناء'),
    WordItem('Blueprint', 'مخطط هندسي', 'منزل وبناء'),
    WordItem('Renovation', 'تجديد', 'منزل وبناء'),
    WordItem('Maintenance', 'صيانة', 'منزل وبناء'),
  ];

  static const List<String> categories = [
    'الكل',
    'فواكه وخضار',
    'طعام ومشروبات',
    'حلويات ومكسرات',
    'مطعم وطعم',
    'أفعال',
    'صفات وظروف',
    'طبيعة وطقس',
    'منزل وبناء',
  ];

  String selectedCategory = 'الكل';
  String query = '';
  int cardIndex = 0;
  bool showMeaning = false;
  final Set<String> learned = {};

  int quizScore = 0;
  int quizTotal = 0;
  int quizIndex = 0;
  List<String> quizOptions = [];
  String? quizFeedback;
  final Random _rng = Random();

  List<WordItem> get filteredWords {
    final q = query.trim().toLowerCase();
    return allWords.where((w) {
      final catOk = selectedCategory == 'الكل' || w.category == selectedCategory;
      if (!catOk) return false;
      if (q.isEmpty) return true;
      return w.en.toLowerCase().contains(q) || w.ar.contains(q);
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _prepareQuiz(0);
  }

  void _prepareQuiz(int idx) {
    final pool = filteredWords;
    if (pool.isEmpty) {
      quizOptions = [];
      return;
    }
    final safeIdx = idx % pool.length;
    final current = pool[safeIdx];
    final distractors = allWords
        .where((w) => w.ar != current.ar)
        .map((w) => w.ar)
        .toSet()
        .toList()
      ..shuffle(_rng);
    quizIndex = safeIdx;
    quizOptions = [current.ar, ...distractors.take(3)]..shuffle(_rng);
  }

  void _checkAnswer(String opt) {
    final pool = filteredWords;
    if (pool.isEmpty) return;
    final current = pool[quizIndex % pool.length];
    final ok = opt == current.ar;
    setState(() {
      quizTotal++;
      if (ok) {
        quizScore++;
        quizFeedback = 'صحيح! ${current.en} = ${current.ar}';
      } else {
        quizFeedback = 'خطأ، الصحيحة: ${current.ar}';
      }
      _prepareQuiz(quizIndex + 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pool = filteredWords;
    final currentCard = pool.isEmpty ? null : pool[cardIndex % pool.length];

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('تعلّم الإنجليزية (${learned.length}/${allWords.length})'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.style), text: 'البطاقات'),
              Tab(icon: Icon(Icons.quiz), text: 'كويز'),
              Tab(icon: Icon(Icons.list), text: 'القاموس'),
            ],
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'ابحث بالإنجليزية أو العربية...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (val) {
                  setState(() {
                    query = val;
                    cardIndex = 0;
                    showMeaning = false;
                    quizFeedback = null;
                    _prepareQuiz(0);
                  });
                },
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final cat = categories[i];
                  return ChoiceChip(
                    label: Text(cat),
                    selected: cat == selectedCategory,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = cat;
                        cardIndex = 0;
                        showMeaning = false;
                        quizFeedback = null;
                        _prepareQuiz(0);
                      });
                    },
                  );
                },
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  // 1. البطاقات
                  currentCard == null
                      ? const Center(child: Text('ما كاين حتى كلمة مطابقة'))
                      : Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${currentCard.category} • ${(cardIndex % pool.length) + 1}/${pool.length}',
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                width: double.infinity,
                                child: Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(24),
                                    child: Column(
                                      children: [
                                        Text(
                                          currentCard.en,
                                          style: Theme.of(context).textTheme.headlineMedium,
                                          textAlign: TextAlign.center,
                                        ),
                                        const SizedBox(height: 14),
                                        Text(
                                          showMeaning ? currentCard.ar : 'اضغط إظهار المعنى',
                                          style: Theme.of(context).textTheme.titleLarge,
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                alignment: WrapAlignment.center,
                                children: [
                                  FilledButton(
                                    onPressed: () => setState(() => showMeaning = !showMeaning),
                                    child: Text(showMeaning ? 'إخفاء' : 'إظهار المعنى'),
                                  ),
                                  OutlinedButton(
                                    onPressed: () => setState(() => learned.add(currentCard.en)),
                                    child: Text(
                                      learned.contains(currentCard.en) ? 'محفوظة ✓' : 'حفظت الكلمة',
                                    ),
                                  ),
                                  FilledButton.tonal(
                                    onPressed: () => setState(() {
                                      cardIndex = (cardIndex + 1) % pool.length;
                                      showMeaning = false;
                                    }),
                                    child: const Text('التالية'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                  // 2. الكويز
                  pool.isEmpty
                      ? const Center(child: Text('ما كاين حتى سؤال'))
                      : Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('النقاط: $quizScore / $quizTotal',
                                  style: Theme.of(context).textTheme.titleLarge),
                              const SizedBox(height: 14),
                              Text(
                                'ما معنى: ${pool[quizIndex % pool.length].en}؟',
                                style: Theme.of(context).textTheme.headlineSmall,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 20),
                              ...quizOptions.map(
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
                              if (quizFeedback != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Text(
                                    quizFeedback!,
                                    style: const TextStyle(fontWeight: FontWeight.bold),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                            ],
                          ),
                        ),

                  // 3. القاموس الكامل
                  ListView.separated(
                    itemCount: pool.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, i) {
                      final w = pool[i];
                      final isLearned = learned.contains(w.en);
                      return ListTile(
                        title: Text(w.en),
                        subtitle: Text('${w.ar} • ${w.category}'),
                        trailing: IconButton(
                          icon: Icon(
                            isLearned ? Icons.check_circle : Icons.radio_button_unchecked,
                            color: isLearned ? Colors.green : null,
                          ),
                          onPressed: () => setState(() {
                            if (isLearned) {
                              learned.remove(w.en);
                            } else {
                              learned.add(w.en);
                            }
                          }),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
