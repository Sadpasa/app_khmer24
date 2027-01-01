import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/language_provider.dart';

const _translations = <String, Map<String, String>>{
  'km': {
    'home':'ទំព័រដើម','notifications':'ការជូនដំណឹង','post':'ផ្សាយ','messages':'សារ','account':'គណនី',
    'search':'ស្វែងរកទំនិញ...','nearby':'នៅជិតខ្ញុំ','viewMore':'មើលបន្ថែម','latest':'ការផ្សាយថ្មីៗ',
    'market':'ទីផ្សារពេញនិយម','profile':'ការកំណត់','language':'ភាសា','theme':'រូបរាងកម្មវិធី',
    'dark':'របៀបងងឹត','light':'របៀបភ្លឺ','chooseLanguage':'ជ្រើសរើសភាសា','english':'English',
    'khmer':'ខ្មែរ','chinese':'中文','korean':'한국어','myAds':'ការផ្សាយរបស់ខ្ញុំ',
    'favorites':'ចូលចិត្ត','subscription':'ការជាវ','saved':'បានរក្សាទុក','jobs':'ការងារ',
    'manage':'គ្រប់គ្រង','logout':'ចាកចេញ','about':'អំពីកម្មវិធី','settings':'ការកំណត់',
    'notLogged':'អ្នកមិនទាន់ចូលគណនី','login':'ចូលគណនី / ចុះឈ្មោះ','all':'ទាំងអស់',
  },
  'en': {
    'home':'Home','notifications':'Notifications','post':'Post Ad','messages':'Messages','account':'Account',
    'search':'Search products...','nearby':'Nearby to you','viewMore':'View More','latest':'Latest Ads',
    'market':'Marketplace highlights','profile':'Account settings','language':'Language','theme':'App appearance',
    'dark':'Dark mode','light':'Light mode','chooseLanguage':'Choose language','english':'English',
    'khmer':'Khmer','chinese':'Chinese','korean':'Korean','myAds':'My Ads','favorites':'Favorites',
    'subscription':'Subscription','saved':'Saved','jobs':'Jobs','manage':'Manage','logout':'Log out',
    'about':'About app','settings':'Settings','notLogged':'You are not logged in','login':'Log in / Register','all':'All',
  },
  'zh': {
    'home':'首页','notifications':'通知','post':'发布','messages':'消息','account':'账户',
    'search':'搜索商品...','nearby':'附近推荐','viewMore':'查看更多','latest':'最新商品',
    'market':'市场精选','profile':'账户设置','language':'语言','theme':'应用外观',
    'dark':'深色模式','light':'浅色模式','chooseLanguage':'选择语言','english':'英语',
    'khmer':'高棉语','chinese':'中文','korean':'韩语','myAds':'我的发布','favorites':'收藏',
    'subscription':'订阅','saved':'已保存','jobs':'工作','manage':'管理','logout':'退出登录',
    'about':'关于应用','settings':'设置','notLogged':'您尚未登录','login':'登录 / 注册','all':'全部',
  },
  'ko': {
    'home':'홈','notifications':'알림','post':'등록','messages':'메시지','account':'계정',
    'search':'상품 검색...','nearby':'내 주변','viewMore':'더 보기','latest':'최신 등록',
    'market':'마켓 하이라이트','profile':'계정 설정','language':'언어','theme':'앱 모양',
    'dark':'다크 모드','light':'라이트 모드','chooseLanguage':'언어 선택','english':'영어',
    'khmer':'크메르어','chinese':'중국어','korean':'한국어','myAds':'내 광고','favorites':'즐겨찾기',
    'subscription':'구독','saved':'저장됨','jobs':'채용','manage':'관리','logout':'로그아웃',
    'about':'앱 정보','settings':'설정','notLogged':'로그인하지 않았습니다','login':'로그인 / 가입','all':'전체',
  },
};
String appText(WidgetRef ref, String key) {
  final lang = ref.watch(languageProvider);
  return _translations[lang]?[key] ?? _translations['km']![key] ?? key;
}
String textFor(String lang, String key) => _translations[lang]?[key] ?? _translations['km']![key] ?? key;
