import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/chat_thread.dart';
import '../models/product.dart';

// Paste one real photo link between the quotes for each product
const _photos = <String, String>{
  'camry': '',
  'lexus': '',
  'prius': '',
  'scoopy': '',
  'nmax': '',
  'iphone': '',
  'samsung': '',
  'macbook': '',
  'gamingpc': '',
  'land': '',
  'house': '',
  'sofa': '',
  'bed': '',
  'nike': '',
  'job': '',
  'poodle': '',
  'aircon': '',
};

const double kMaxPrice = 100000;

const categories = <Category>[
  Category('រថយន្ត', Icons.directions_car),
  Category('ម៉ូតូ', Icons.two_wheeler),
  Category('ទូរស័ព្ទ', Icons.smartphone),
  Category('កុំព្យូទ័រ', Icons.laptop),
  Category('អចលនទ្រព្យ', Icons.home_work),
  Category('គ្រឿងសង្ហារិម', Icons.chair),
  Category('សម្លៀកបំពាក់', Icons.checkroom),
  Category('ការងារ', Icons.work),
  Category('សត្វចិញ្ចឹម', Icons.pets),
  Category('សេវាកម្ម', Icons.build),
];

const locations = <String>[
  'ភ្នំពេញ',
  'សៀមរាប',
  'បាត់ដំបង',
  'កណ្តាល',
  'កំពង់ចាម',
  'កំពត',
  'ព្រះសីហនុ',
  'តាកែវ',
  'កំពង់ស្ពឺ',
];

const bannerImages = <String>[
  'https://picsum.photos/seed/k24banner1/900/360',
  'https://picsum.photos/seed/k24banner2/900/360',
  'https://picsum.photos/seed/k24banner3/900/360',
  'https://picsum.photos/seed/k24banner4/900/360',
];

const mockChats = <ChatThread>[
  ChatThread('សុខា', 'ទំនិញនេះនៅមានទេ?', '10:30', 2),
  ChatThread('ដារ៉ា', 'អាចបញ្ចុះតម្លៃបានទេ?', 'ម្សិលមិញ', 0),
  ChatThread('វិច្ឆិកា', 'អរគុណច្រើន!', 'ម្សិលមិញ', 0),
  ChatThread('ម៉ានិត', 'ខ្ញុំអាចមកមើលថ្ងៃស្អែកបាន', '2 ថ្ងៃមុន', 1),
];

List<String> _imgs(String name) {
  final link = _photos[name] ?? '';
  return [link.isEmpty ? 'icon:$name' : link];
}

Product _p(
  int id,
  String title,
  double price,
  String category,
  String location,
  String seed,
  String desc,
  String seller,
  String phone, {
  String condition = 'ប្រើហើយ',
  int hours = 3,
  int views = 120,
}) {
  return Product(
    id: id,
    title: title,
    price: price,
    category: category,
    location: location,
    images: _imgs(seed),
    description: desc,
    seller: seller,
    phone: phone,
    condition: condition,
    postedAt: DateTime.now().subtract(Duration(hours: hours)),
    views: views,
  );
}

final mockProducts = <Product>[
  _p(1, 'Toyota Camry 2018', 21500, 'រថយន្ត', 'ភ្នំពេញ', 'camry',
      'ឡានស្អាត ម៉ាស៊ីនល្អ ឯកសារគ្រប់គ្រាន់ ប្រើប្រាស់តិច។ អាចមកសាកល្បងបាន។',
      'សុខា', '012 345 678', hours: 1, views: 340),
  _p(2, 'Lexus RX350 2016', 38000, 'រថយន្ត', 'សៀមរាប', 'lexus',
      'ឡានស្រុកខ្មែរ ពណ៌ស ពិសេសខ្លាំង ផ្ទៃក្នុងស្អាត។',
      'ដារ៉ា', '011 222 333', hours: 5, views: 512),
  _p(3, 'Toyota Prius 2012', 9800, 'រថយន្ត', 'កណ្តាល', 'prius',
      'ឡានសន្សំសំចៃសាំង ត្រជាក់ល្អ ម៉ាស៊ីនស្ងាត់។',
      'ពិសិដ្ឋ', '097 555 666', hours: 9, views: 210),
  _p(4, 'Honda Scoopy 2023', 1850, 'ម៉ូតូ', 'ភ្នំពេញ', 'scoopy',
      'ម៉ូតូថ្មី 95% ប្រើតែ 3 ខែ មានសៀវភៅគ្រប់គ្រាន់។',
      'រតនា', '015 999 000', condition: 'ថ្មី', hours: 2, views: 180),
  _p(5, 'Yamaha NMAX 2022', 2400, 'ម៉ូតូ', 'បាត់ដំបង', 'nmax',
      'ម៉ូតូ NMAX ស្អាត ម៉ាស៊ីនល្អ ស្លាកលេខ បាត់ដំបង។',
      'វុទ្ធី', '098 111 444', hours: 12, views: 95),
  _p(6, 'iPhone 15 Pro Max 256GB', 1150, 'ទូរស័ព្ទ', 'ភ្នំពេញ', 'iphone',
      'ថ្មី 99% មានប្រអប់ និងគ្រឿងបន្លាស់គ្រប់ដុំ ថ្ម 100%។',
      'វិច្ឆិកា', '096 111 222', hours: 1, views: 620),
  _p(7, 'Samsung Galaxy S24 Ultra', 980, 'ទូរស័ព្ទ', 'ព្រះសីហនុ', 'samsung',
      'ទិញមកប្រើតែ 2 ខែ ដាច់ថ្លៃដាច់ថ្លៃ មានធានាពីហាង។',
      'សោភា', '093 777 888', hours: 6, views: 270),
  _p(8, 'MacBook Air M2 2023', 899, 'កុំព្យូទ័រ', 'ភ្នំពេញ', 'macbook',
      'RAM 8GB / SSD 256GB ថ្មខ្លាំង ប្រើបានយូរ មិនធ្លាប់ជួសជុល។',
      'ម៉ានិត', '010 777 888', hours: 4, views: 330),
  _p(9, 'Gaming PC RTX 4060', 1200, 'កុំព្យូទ័រ', 'កណ្តាល', 'gamingpc',
      'Ryzen 5 / 16GB RAM / RTX 4060 លេងហ្គេមបានស្រួល។',
      'សាម៉ាត', '015 123 987', hours: 20, views: 150),
  _p(10, 'ដីឡូត៍ 5x20 ជិតផ្លូវធំ', 45000, 'អចលនទ្រព្យ', 'កំពត', 'land',
      'ដីប្លង់រឹង ទំហំ 5x20 ម៉ែត្រ ជិតផ្សារ និងសាលារៀន។',
      'លោក ចាន់', '012 888 999', hours: 30, views: 410),
  _p(11, 'ផ្ទះល្វែង 2 ជាន់', 89000, 'អចលនទ្រព្យ', 'ភ្នំពេញ', 'house',
      'ផ្ទះល្វែងថ្មី 4 បន្ទប់គេង 3 បន្ទប់ទឹក ជិតផ្លូវធំ។',
      'អ្នកស្រី ស្រីមុំ', '017 123 456',
      condition: 'ថ្មី', hours: 48, views: 880),
  _p(12, 'សាឡុងស្បែក 3 កៅអី', 350, 'គ្រឿងសង្ហារិម', 'ភ្នំពេញ', 'sofa',
      'សាឡុងស្បែកពិត ពណ៌ត្នោត ស្អាតល្អ។',
      'ដារ៉ា', '098 321 654', hours: 7, views: 90),
  _p(13, 'គ្រែគេង King Size', 280, 'គ្រឿងសង្ហារិម', 'តាកែវ', 'bed',
      'គ្រែឈើ King Size មានពូកស្រាប់ ឈើធន់។',
      'សុភា', '093 654 987', hours: 15, views: 70),
  _p(14, 'Nike Air Max ទំហំ 42', 65, 'សម្លៀកបំពាក់', 'ភ្នំពេញ', 'nike',
      'ស្បែកជើងពិតប្រាកដ ពាក់តែម្តង។',
      'ចន្ធូ', '086 456 789', condition: 'ថ្មី', hours: 10, views: 60),
  _p(15, 'ត្រូវការបុគ្គលិកលក់ 5 នាក់', 300, 'ការងារ', 'សៀមរាប', 'job',
      'ប្រាក់ខែចាប់ពី \$300 + កម្រៃជើងសារ។ ទទួលយកអ្នកគ្មានបទពិសោធន៍។',
      'ក្រុមហ៊ុន ABC', '012 600 700',
      condition: 'ថ្មី', hours: 8, views: 430),
  _p(16, 'កូនឆ្កែ Poodle', 250, 'សត្វចិញ្ចឹម', 'កំពង់ចាម', 'poodle',
      'អាយុ 2 ខែ ចាក់ថ្នាំបង្ការរួច ស្លូតបូត។',
      'សុខលី', '077 321 123', condition: 'ថ្មី', hours: 3, views: 190),
  _p(17, 'ជួសជុលម៉ាស៊ីនត្រជាក់', 20, 'សេវាកម្ម', 'កំពង់ស្ពឺ', 'aircon',
      'ជួសជុល លាងសម្អាត ដំឡើងម៉ាស៊ីនត្រជាក់ គ្រប់ម៉ាក មានធានា។',
      'ជាង វុទ្ធា', '081 222 111', hours: 22, views: 75),
];