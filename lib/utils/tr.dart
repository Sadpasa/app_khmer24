import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/language_provider.dart';

// key: [Khmer, Chinese, Korean]
const _words = <String, List<String>>{
  'Profile': ['គណនី', '个人资料', '프로필'],
  'Guest': ['ភ្ញៀវ', '访客', '게스트'],
  'Not logged in': ['មិនទាន់ចូលគណនី', '未登录', '로그인하지 않음'],
  'My Cart': ['កន្ត្រករបស់ខ្ញុំ', '我的购物车', '내 장바구니'],
  'Post Ad': ['ផ្សាយលក់', '发布广告', '광고 등록'],
  'My Ads': ['ការផ្សាយរបស់ខ្ញុំ', '我的广告', '내 광고'],
  'Settings': ['ការកំណត់', '设置', '설정'],
  'Login': ['ចូលគណនី', '登录', '로그인'],
  'Logout': ['ចាកចេញ', '退出登录', '로그아웃'],
  'Dark mode': ['ផ្ទៃងងឹត', '深色模式', '다크 모드'],
  'Language': ['ភាសា', '语言', '언어'],
  'New': ['ថ្មី', '全新', '새 상품'],
  'min ago': ['នាទីមុន', '分钟前', '분 전'],
  'hours ago': ['ម៉ោងមុន', '小时前', '시간 전'],
  'days ago': ['ថ្ងៃមុន', '天前', '일 전'],
};

// Khmer place name: [English, Chinese, Korean]
const _places = <String, List<String>>{
  'ភ្នំពេញ': ['Phnom Penh', '金边', '프놈펜'],
  'សៀមរាប': ['Siem Reap', '暹粒', '시엠립'],
  'បាត់ដំបង': ['Battambang', '马德望', '바탐방'],
  'កណ្តាល': ['Kandal', '干丹', '칸달'],
  'កំពង់ចាម': ['Kampong Cham', '磅湛', '캄퐁참'],
  'កំពត': ['Kampot', '贡布', '캄폿'],
  'ព្រះសីហនុ': ['Sihanoukville', '西港', '시아누크빌'],
  'តាកែវ': ['Takeo', '茶胶', '타케오'],
  'កំពង់ស្ពឺ': ['Kampong Speu', '磅士卑', '캄퐁스페우'],
};

String tr(WidgetRef ref, String key) {
  final lang = ref.watch(languageProvider);
  final i = const ['km', 'zh', 'ko'].indexOf(lang);
  return i < 0 ? key : _words[key]?[i] ?? key;
}

String trPlace(WidgetRef ref, String place) {
  final lang = ref.watch(languageProvider);
  final i = const ['en', 'zh', 'ko'].indexOf(lang);
  return i < 0 ? place : _places[place]?[i] ?? place;
}

String trTime(WidgetRef ref, DateTime time) {
  final d = DateTime.now().difference(time);
  if (d.inMinutes < 60) return '${d.inMinutes} ${tr(ref, 'min ago')}';
  if (d.inHours < 24) return '${d.inHours} ${tr(ref, 'hours ago')}';
  return '${d.inDays} ${tr(ref, 'days ago')}';
}