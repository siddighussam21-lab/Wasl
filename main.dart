import 'package:flutter/material.dart';

void main() => runApp(const WaslApp());

const Color ink = Color(0xFF090B12);
const Color panel = Color(0xFF171A27);
const Color violet = Color(0xFF9B7BFF);

class WaslApp extends StatelessWidget {
  const WaslApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WASL',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: ink,
        colorScheme: ColorScheme.fromSeed(
          seedColor: violet,
          brightness: Brightness.dark,
          surface: panel,
        ),
        useMaterial3: true,
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const FeedPage(),
      const DiscoverPage(),
      const CreatePage(),
      const InboxPage(),
      const ProfilePage(),
    ];
    return Scaffold(
      body: IndexedStack(index: tab, children: pages),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF10131D),
        indicatorColor: violet.withOpacity(.20),
        selectedIndex: tab,
        onDestinationSelected: (value) => setState(() => tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.search), label: 'اكتشف'),
          NavigationDestination(icon: Icon(Icons.add_box_outlined), label: 'نشر'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'الرسائل'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'حسابي'),
        ],
      ),
    );
  }
}

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});
  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  final liked = <int>{};
  final captions = [
    ('sara.daily', 'لحظات جميلة تستحق المشاركة ✨', 'رحلة صغيرة وذكريات كبيرة'),
    ('omar_world', 'اكتشف العالم من حولك 🌍', 'كل يوم فرصة جديدة'),
    ('noura_art', 'مساحة للإبداع والفن 🎨', 'شارك موهبتك مع WASL'),
  ];

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      itemCount: captions.length,
      itemBuilder: (context, index) {
        final item = captions[index];
        return Stack(
          fit: StackFit.expand,
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    [const Color(0xFF25304C), const Color(0xFF5A3B75)],
                    [const Color(0xFF174B52), const Color(0xFF18243B)],
                    [const Color(0xFF67402D), const Color(0xFF28203F)],
                  ][index],
                ),
              ),
              child: Center(
                child: Icon(
                  [Icons.landscape, Icons.public, Icons.palette][index],
                  size: 112,
                  color: Colors.white.withOpacity(.18),
                ),
              ),
            ),
            Positioned(
              top: 54, left: 0, right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text('لك', style: TextStyle(color: Colors.white70, fontSize: 16)),
                  SizedBox(width: 22),
                  Text('WASL', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900, letterSpacing: 2)),
                  SizedBox(width: 22),
                  Text('متابعة', style: TextStyle(color: Colors.white70, fontSize: 16)),
                ],
              ),
            ),
            Positioned(
              right: 14, bottom: 105,
              child: Column(
                children: [
                  const CircleAvatar(radius: 25, backgroundColor: violet, child: Icon(Icons.person, color: Colors.white)),
                  const SizedBox(height: 22),
                  IconButton(
                    onPressed: () => setState(() => liked.contains(index) ? liked.remove(index) : liked.add(index)),
                    icon: Icon(liked.contains(index) ? Icons.favorite : Icons.favorite_border,
                        color: liked.contains(index) ? Colors.pinkAccent : Colors.white, size: 34),
                  ),
                  Text(liked.contains(index) ? '1.1K' : '1.0K'),
                  const SizedBox(height: 16),
                  const Icon(Icons.mode_comment_outlined, size: 31),
                  const Text('128'),
                  const SizedBox(height: 16),
                  const Icon(Icons.share_outlined, size: 29),
                  const Text('مشاركة'),
                ],
              ),
            ),
            Positioned(
              left: 18, right: 82, bottom: 112,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('@${item.$1}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                  const SizedBox(height: 8),
                  Text(item.$2, style: const TextStyle(fontSize: 15)),
                  const SizedBox(height: 5),
                  Text(item.$3, style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class PageFrame extends StatelessWidget {
  final String title;
  final Widget child;
  const PageFrame({super.key, required this.title, required this.child});
  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
        const SizedBox(height: 18),
        Expanded(child: child),
      ]),
    ),
  );
}

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'اكتشف',
    child: Column(children: [
      TextField(decoration: InputDecoration(hintText: 'ابحث عن أشخاص أو فيديوهات', prefixIcon: const Icon(Icons.search), filled: true, fillColor: panel, border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none))),
      const SizedBox(height: 20),
      const Align(alignment: Alignment.centerRight, child: Text('مواضيع رائجة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
      const SizedBox(height: 12),
      Wrap(spacing: 8, runSpacing: 8, children: ['#WASL', '#السفر', '#الكوميديا', '#الموسيقى', '#الطبخ', '#الرياضة'].map((s) => Chip(label: Text(s), backgroundColor: panel)).toList()),
    ]),
  );
}

class CreatePage extends StatelessWidget {
  const CreatePage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'أنشئ فيديو',
    child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(width: 112, height: 112, decoration: BoxDecoration(color: violet.withOpacity(.16), borderRadius: BorderRadius.circular(30)), child: const Icon(Icons.video_call_outlined, size: 58, color: violet)),
      const SizedBox(height: 20),
      const Text('مساحتك لمشاركة اللحظات', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      const Text('رفع الفيديو سيُفعّل في المرحلة التالية', style: TextStyle(color: Colors.white60)),
      const SizedBox(height: 20),
      FilledButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ميزة رفع الفيديو قيد التجهيز'))), icon: const Icon(Icons.add), label: const Text('اختيار فيديو')),
    ])),
  );
}

class InboxPage extends StatelessWidget {
  const InboxPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'الرسائل',
    child: const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(Icons.forum_outlined, size: 65, color: violet),
      SizedBox(height: 15),
      Text('ستظهر محادثاتك هنا', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
      SizedBox(height: 6),
      Text('المراسلة ستُضاف عند ربط قاعدة البيانات', style: TextStyle(color: Colors.white60)),
    ])),
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'حسابي',
    child: Column(children: [
      const CircleAvatar(radius: 42, backgroundColor: violet, child: Icon(Icons.person, size: 48)),
      const SizedBox(height: 12),
      const Text('مستخدم WASL', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const Text('@new_user', style: TextStyle(color: Colors.white60)),
      const SizedBox(height: 20),
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: const [
        _Stat(number: '0', label: 'متابعون'),
        _Stat(number: '0', label: 'يتابع'),
        _Stat(number: '0', label: 'إعجابات'),
      ]),
      const SizedBox(height: 25),
      const Divider(color: Colors.white12),
      const ListTile(leading: Icon(Icons.video_library_outlined), title: Text('فيديوهاتي')),
      const ListTile(leading: Icon(Icons.settings_outlined), title: Text('الإعدادات')),
    ]),
  );
}

class _Stat extends StatelessWidget {
  final String number, label;
  const _Stat({required this.number, required this.label});
  @override
  Widget build(BuildContext context) => Column(children: [
    Text(number, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
    Text(label, style: const TextStyle(color: Colors.white60)),
  ]);
}
