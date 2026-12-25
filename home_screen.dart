import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/college_post.dart';
import '../services/college_api.dart';

const String websiteUrl = 'https://ssmkeshpur.ac.in';
const String studentPortalUrl = 'https://ssmv-cloud.in/StudentPortal/Login.aspx';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  final _pages = const [HomeTab(), NoticesTab(), DepartmentsTab(), ServicesTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.campaign_outlined), selectedIcon: Icon(Icons.campaign), label: 'Notices'),
          NavigationDestination(icon: Icon(Icons.account_balance_outlined), selectedIcon: Icon(Icons.account_balance), label: 'Departments'),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), selectedIcon: Icon(Icons.grid_view), label: 'More'),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 190,
          flexibleSpace: FlexibleSpaceBar(
            title: const Text('Sukumar Sengupta Mahavidyalaya', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            background: Container(
              decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF12345A), Color(0xFF2875A8)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
              child: const Center(child: Icon(Icons.account_balance, color: Colors.white, size: 76)),
            ),
          ),
        ),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Welcome to our Institution', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            const Text('Education for Knowledge, Values and Excellence', style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: _QuickCard(icon: Icons.person, title: 'Student Login', onTap: () => _open(studentPortalUrl))),
              const SizedBox(width: 10),
              Expanded(child: _QuickCard(icon: Icons.web, title: 'Official Website', onTap: () => _open(websiteUrl))),
            ]),
            const SizedBox(height: 22),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Latest Notices', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
              TextButton(onPressed: () {}, child: const Text('View all')),
            ]),
            const NoticesList(compact: true),
            const SizedBox(height: 20),
            const Text('About the College', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Established in 2004 at Keshpur, Paschim Medinipur. Affiliated to Vidyasagar University and accredited by NAAC with Grade B.'),
            const SizedBox(height: 18),
            const Text('Explore', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              _chip(context, 'Courses', Icons.menu_book, 'https://ssmkeshpur.ac.in/courses/'),
              _chip(context, 'Gallery', Icons.photo_library, 'https://ssmkeshpur.ac.in/gallery/'),
              _chip(context, 'Downloads', Icons.download, 'https://ssmkeshpur.ac.in/downloads/'),
              _chip(context, 'Contact', Icons.call, 'https://ssmkeshpur.ac.in/contact/'),
            ]),
          ]),
        )),
      ]),
    );
  }
}

class NoticesTab extends StatelessWidget {
  const NoticesTab({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(appBar: _TopBar(title: 'Latest Notices'), body: NoticesList());
}

class DepartmentsTab extends StatelessWidget {
  const DepartmentsTab({super.key});
  static const departments = [
    'Bengali','Education','English','History','Sanskrit','Philosophy','Political Science','Physical Education',
    'Mathematics','Chemistry','Physics','Nutrition','Physiology','Zoology','Geography','Anthropology','Botany'
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const _TopBar(title: 'Departments'),
    body: ListView.separated(
      padding: const EdgeInsets.all(12), itemCount: departments.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, i) => ListTile(
        leading: const CircleAvatar(child: Icon(Icons.school_outlined)),
        title: Text(departments[i]), trailing: const Icon(Icons.open_in_new),
        onTap: () => _open('$websiteUrl/departments/'),
      ),
    ),
  );
}

class ServicesTab extends StatelessWidget {
  const ServicesTab({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const _TopBar(title: 'Student Services & More'),
    body: ListView(children: [
      _ServiceTile(icon: Icons.login, title: 'Student Login', subtitle: 'Open the existing secure student portal', url: studentPortalUrl),
      _ServiceTile(icon: Icons.people_alt_outlined, title: 'Staff Login', url: 'https://ssmv-cloud.in/Login.aspx?redirecturl=College&type=S'),
      _ServiceTile(icon: Icons.groups_outlined, title: 'Alumni Login', url: 'https://ssmv-cloud.in/alumni/alumnilogin.aspx'),
      _ServiceTile(icon: Icons.menu_book, title: 'Courses & Syllabus', url: '$websiteUrl/courses/'),
      _ServiceTile(icon: Icons.photo_library_outlined, title: 'Media & Gallery', url: '$websiteUrl/gallery/'),
      _ServiceTile(icon: Icons.download_outlined, title: 'Downloads', url: '$websiteUrl/downloads/'),
      _ServiceTile(icon: Icons.account_balance, title: 'Vidyasagar University', url: 'https://www.vidyasagar.ac.in'),
      _ServiceTile(icon: Icons.call_outlined, title: 'Contact College', url: '$websiteUrl/contact/'),
    ]),
  );
}

class NoticesList extends StatefulWidget {
  final bool compact;
  const NoticesList({super.key, this.compact = false});
  @override
  State<NoticesList> createState() => _NoticesListState();
}

class _NoticesListState extends State<NoticesList> {
  late Future<List<CollegePost>> _future;
  @override
  void initState() { super.initState(); _future = CollegeApi.latestNotices(limit: widget.compact ? 5 : 30); }
  @override
  Widget build(BuildContext context) => FutureBuilder<List<CollegePost>>(
    future: _future,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) return const Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator()));
      if (snapshot.hasError) return Padding(padding: const EdgeInsets.all(16), child: Text('Notices could not be loaded. Please check your connection or visit $websiteUrl.'));
      final items = snapshot.data ?? [];
      if (items.isEmpty) return const Text('No notices available.');
      return Column(children: items.map((post) => Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: ListTile(
          leading: const Icon(Icons.notifications_active_outlined, color: Color(0xFF12345A)),
          title: Text(post.title, maxLines: 3, overflow: TextOverflow.ellipsis),
          subtitle: Text(post.date == null ? 'College Notice' : _date(post.date!)),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _open(post.link),
        ),
      )).toList());
    },
  );
}

class _TopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const _TopBar({required this.title});
  @override
  Widget build(BuildContext context) => AppBar(title: Text(title));
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _QuickCard extends StatelessWidget {
  final IconData icon; final String title; final VoidCallback onTap;
  const _QuickCard({required this.icon, required this.title, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(12), child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
    child: Column(children: [Icon(icon, size: 28, color: const Color(0xFF12345A)), const SizedBox(height: 7), Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600))]),
  )));
}

class _ServiceTile extends StatelessWidget {
  final IconData icon; final String title; final String? subtitle; final String url;
  const _ServiceTile({required this.icon, required this.title, required this.url, this.subtitle});
  @override
  Widget build(BuildContext context) => ListTile(leading: Icon(icon), title: Text(title), subtitle: subtitle == null ? null : Text(subtitle!), trailing: const Icon(Icons.open_in_new), onTap: () => _open(url));
}

Widget _chip(BuildContext context, String title, IconData icon, String url) => ActionChip(avatar: Icon(icon, size: 18), label: Text(title), onPressed: () => _open(url));

Future<void> _open(String url) async {
  final uri = Uri.parse(url);
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

String _date(DateTime value) => '${value.day.toString().padLeft(2, '0')}/${value.month.toString().padLeft(2, '0')}/${value.year}';
