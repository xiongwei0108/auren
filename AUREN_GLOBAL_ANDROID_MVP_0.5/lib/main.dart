import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() => runApp(const AurenApp());

class AurenApp extends StatefulWidget {
  const AurenApp({super.key});

  @override
  State<AurenApp> createState() => _AurenAppState();
}

class _AurenAppState extends State<AurenApp> {
  Locale _locale = const Locale('en');

  static const supported = <Locale>[
    Locale('en'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    Locale('ja'), Locale('ko'), Locale('fr'), Locale('es'), Locale('de'),
  ];

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'AUREN',
    debugShowCheckedModeBanner: false,
    locale: _locale,
    supportedLocales: supported,
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    theme: ThemeData(
      colorSchemeSeed: const Color(0xFFB99A62),
      brightness: Brightness.dark,
      useMaterial3: true,
    ),
    home: HomePage(
      onLocale: (v) => setState(() => _locale = v),
      locale: _locale,
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.onLocale,
    required this.locale,
  });

  final ValueChanged<Locale> onLocale;
  final Locale locale;

  static const copy = <String, Map<String, String>>{
    'en': {
      'tag':'GLOBAL INTELLIGENCE',
      'headline':'See what moves the world.',
      'sub':'AI, technology and financial intelligence — in one place.',
      'news':'Top stories',
      'markets':'Market watch',
      'brief':'AI brief',
      'coming':'Live data connections are coming soon.',
      'back':'Back',
      'status':'Coming soon',
      'newsDesc':'Explore global news and important developments across technology, business and finance.',
      'marketDesc':'Explore financial markets, asset categories and market information.',
      'briefDesc':'AI-powered summaries and insights will be available here.',
    },
    'zh-Hans': {
      'tag':'全球智能资讯',
      'headline':'洞察正在改变世界的力量。',
      'sub':'AI、科技与金融资讯，一站掌握。',
      'news':'全球热点',
      'markets':'市场观察',
      'brief':'AI 摘要',
      'coming':'实时数据服务接入中。',
      'back':'返回',
      'status':'功能开发中',
      'newsDesc':'浏览全球新闻，了解科技、商业与金融领域的重要动态。',
      'marketDesc':'查看金融市场、资产分类及市场信息。',
      'briefDesc':'AI 智能摘要与资讯分析功能将在这里提供。',
    },
    'zh-Hant': {
      'tag':'全球智能資訊',
      'headline':'洞察正在改變世界的力量。',
      'sub':'AI、科技與金融資訊，一站掌握。',
      'news':'全球焦點',
      'markets':'市場觀察',
      'brief':'AI 摘要',
      'coming':'即時資料服務接入中。',
      'back':'返回',
      'status':'功能開發中',
      'newsDesc':'瀏覽全球新聞，了解科技、商業與金融領域的重要動態。',
      'marketDesc':'查看金融市場、資產分類及市場資訊。',
      'briefDesc':'AI 智能摘要與資訊分析功能將在這裡提供。',
    },
    'ja': {
      'tag':'グローバル・インテリジェンス',
      'headline':'世界を動かす変化を見抜く。',
      'sub':'AI、テクノロジー、金融情報をひとつに。',
      'news':'注目ニュース',
      'markets':'マーケット',
      'brief':'AI 要約',
      'coming':'リアルタイムデータは準備中です。',
      'back':'戻る',
      'status':'開発中',
      'newsDesc':'世界のニュースやテクノロジー、ビジネス、金融の動向を確認できます。',
      'marketDesc':'金融市場や資産カテゴリーの情報を確認できます。',
      'briefDesc':'AIによる要約と分析機能を準備しています。',
    },
    'ko': {
      'tag':'글로벌 인텔리전스',
      'headline':'세상을 움직이는 흐름을 읽다.',
      'sub':'AI, 기술 및 금융 정보를 한곳에서.',
      'news':'주요 뉴스',
      'markets':'시장 동향',
      'brief':'AI 브리핑',
      'coming':'실시간 데이터 연결을 준비 중입니다.',
      'back':'뒤로',
      'status':'개발 중',
      'newsDesc':'글로벌 뉴스와 기술, 비즈니스 및 금융 동향을 확인하세요.',
      'marketDesc':'금융 시장과 자산 정보를 확인할 수 있습니다.',
      'briefDesc':'AI 요약 및 분석 기능을 준비하고 있습니다.',
    },
    'fr': {
      'tag':'INTELLIGENCE MONDIALE',
      'headline':'Comprendre ce qui fait bouger le monde.',
      'sub':'IA, technologie et finance au même endroit.',
      'news':'À la une',
      'markets':'Marchés',
      'brief':'Résumé IA',
      'coming':'Les données en direct arrivent bientôt.',
      'back':'Retour',
      'status':'Bientôt disponible',
      'newsDesc':'Découvrez les actualités mondiales, la technologie, les affaires et la finance.',
      'marketDesc':'Explorez les marchés financiers et les catégories d’actifs.',
      'briefDesc':'Les résumés et analyses par IA seront disponibles ici.',
    },
    'es': {
      'tag':'INTELIGENCIA GLOBAL',
      'headline':'Entiende lo que mueve el mundo.',
      'sub':'IA, tecnología y finanzas en un solo lugar.',
      'news':'Noticias destacadas',
      'markets':'Mercados',
      'brief':'Resumen IA',
      'coming':'Las conexiones de datos en vivo llegarán pronto.',
      'back':'Volver',
      'status':'Próximamente',
      'newsDesc':'Explora noticias globales sobre tecnología, negocios y finanzas.',
      'marketDesc':'Consulta información de mercados financieros y activos.',
      'briefDesc':'Los resúmenes y análisis con IA estarán disponibles aquí.',
    },
    'de': {
      'tag':'GLOBALE INTELLIGENZ',
      'headline':'Verstehen, was die Welt bewegt.',
      'sub':'KI, Technologie und Finanzwissen an einem Ort.',
      'news':'Schlagzeilen',
      'markets':'Märkte',
      'brief':'KI-Kurzinfo',
      'coming':'Live-Datenanbindungen folgen in Kürze.',
      'back':'Zurück',
      'status':'Demnächst verfügbar',
      'newsDesc':'Entdecke globale Nachrichten aus Technologie, Wirtschaft und Finanzen.',
      'marketDesc':'Erkunde Finanzmärkte und verschiedene Anlageklassen.',
      'briefDesc':'KI-Zusammenfassungen und Analysen folgen hier.',
    },
  };

  String get languageKey {
    if (locale.languageCode == 'zh') {
      return locale.scriptCode == 'Hant' ? 'zh-Hant' : 'zh-Hans';
    }
    return locale.languageCode;
  }

  void openFeature(BuildContext context, String key) {
    final t = copy[languageKey] ?? copy['en']!;
    final icons = {
      'news': Icons.public,
      'markets': Icons.show_chart,
      'brief': Icons.auto_awesome,
    };

    final descriptions = {
      'news': t['newsDesc']!,
      'markets': t['marketDesc']!,
      'brief': t['briefDesc']!,
    };

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FeaturePage(
          title: t[key]!,
          description: descriptions[key]!,
          coming: t['coming']!,
          status: t['status']!,
          icon: icons[key]!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = copy[languageKey] ?? copy['en']!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('A U R E N'),
        actions: [
          PopupMenuButton<Locale>(
            tooltip: 'Language',
            onSelected: onLocale,
            itemBuilder: (_) => const [
              PopupMenuItem(value: Locale('en'), child: Text('English')),
              PopupMenuItem(
                value: Locale.fromSubtags(languageCode:'zh',scriptCode:'Hans'),
                child: Text('简体中文'),
              ),
              PopupMenuItem(
                value: Locale.fromSubtags(languageCode:'zh',scriptCode:'Hant'),
                child: Text('繁體中文'),
              ),
              PopupMenuItem(value: Locale('ja'), child: Text('日本語')),
              PopupMenuItem(value: Locale('ko'), child: Text('한국어')),
              PopupMenuItem(value: Locale('fr'), child: Text('Français')),
              PopupMenuItem(value: Locale('es'), child: Text('Español')),
              PopupMenuItem(value: Locale('de'), child: Text('Deutsch')),
            ],
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Icon(Icons.language),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const SizedBox(height: 26),
          Text(
            t['tag']!,
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              letterSpacing: 2.2,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            t['headline']!,
            style: const TextStyle(
              fontSize: 34,
              height: 1.15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            t['sub']!,
            style: TextStyle(
              color: Colors.white.withOpacity(.72),
              fontSize: 16,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 34),

          _FeatureCard(
            icon: Icons.public,
            title: t['news']!,
            subtitle: t['coming']!,
            onTap: () => openFeature(context, 'news'),
          ),
          _FeatureCard(
            icon: Icons.show_chart,
            title: t['markets']!,
            subtitle: t['coming']!,
            onTap: () => openFeature(context, 'markets'),
          ),
          _FeatureCard(
            icon: Icons.auto_awesome,
            title: t['brief']!,
            subtitle: t['coming']!,
            onTap: () => openFeature(context, 'brief'),
          ),

          const SizedBox(height: 22),
          Text(
            'AUREN  •  GLOBAL BY DESIGN',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(.42),
              letterSpacing: 1.3,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

class FeaturePage extends StatelessWidget {
  const FeaturePage({
    super.key,
    required this.title,
    required this.description,
    required this.coming,
    required this.status,
    required this.icon,
  });

  final String title;
  final String description;
  final String coming;
  final String status;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 48),
          Icon(icon, size: 68, color: primary),
          const SizedBox(height: 28),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              height: 1.6,
              color: Colors.white.withOpacity(.75),
            ),
          ),
          const SizedBox(height: 38),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.hourglass_top, color: primary, size: 30),
                  const SizedBox(height: 12),
                  Text(
                    status,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    coming,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 13),
    child: ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 12,
      ),
      leading: Icon(
        icon,
        color: Theme.of(context).colorScheme.primary,
        size: 28,
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 5),
        child: Text(subtitle),
      ),
      trailing: const Icon(Icons.chevron_right),
    ),
  );
}
