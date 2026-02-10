import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import '../../core/theme/theme_provider.dart';
import '../chats/chat_page.dart';


class MainShell extends StatefulWidget {
    MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _bottomIndex = 0;

  final _pages =  [
    _ChatsPage(),
    _StatusPage(),
    _CallsPage(),
    _SettingsPage(),
  ];

  Future<void> _logout() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title:   Text('Logout'),
        content:   Text('Do you want to logout?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child:   Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child:   Text('Logout')),
        ],
      ),
    );

    if (ok == true) {
      await Supabase.instance.client.auth.signOut();
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title:   Text('ChatClone'),
          bottom: _bottomIndex == 0
              ?   TabBar(
            indicatorColor: Colors.red,
              tabs: [
            Tab(text: 'Chats'),
            Tab(text: 'Groups'),
            Tab(text: 'Archive'),
          ])
              : null,

          actions: [
            IconButton(onPressed: _logout, icon:   Icon(Icons.logout)),
          ],
        ),
        drawer: Drawer(
          child: ListView(
            children:   [
              DrawerHeader(child: Center(child: Text('Menu', style: TextStyle(
                fontSize: 30
              ),))),
              ListTile(leading: Icon(Icons.info), title: Text('About')),
              Divider(),
              ListTile(leading: Icon(Icons.help), title: Text('Help')),
            ],
          ),
        ),
        body: _bottomIndex == 0
            ? TabBarView(
          children: [
            _pages[0],
            _SimpleListPage(title: 'Groups'),
            _SimpleListPage(title: 'Archive'),
          ],
        )
            : _pages[_bottomIndex],
        bottomNavigationBar:BottomNavigationBar(
          currentIndex: _bottomIndex,
          onTap: (i) => setState(() => _bottomIndex = i),
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          //backgroundColor: Colors.blueGrey,
          type: BottomNavigationBarType.fixed,
          items:   [
            BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.timelapse), label: 'Status'),
            BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Calls'),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
          ],
        )
      ),
    );
  }
}

class _ChatsPage extends StatelessWidget {
  _ChatsPage();

  @override
  Widget build(BuildContext context) {
    final chats = List.generate(20, (i) => 'Contact ${i + 1}');

    return AnimationLimiter(
      child: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, i) {
          return AnimationConfiguration.staggeredList(
            position: i,
            duration: const Duration(milliseconds: 400),
            child: SlideAnimation(
              verticalOffset: 50.0,
              child: FadeInAnimation(
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(chats[i].split(' ').last)),
                    title: Text(chats[i]),
                    subtitle: Text('Last message preview...'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChatPage(contact: chats[i]),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}


class _StatusPage extends StatelessWidget {
    _StatusPage();

  @override
  Widget build(BuildContext context) {
    // GridView.count + Wrap demo
    return SingleChildScrollView(
      child: Column(
        children: [
            SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children:   [
              Chip(label: Text('My status')),
              Chip(label: Text('Friends')),
              Chip(label: Text('Work')),
            ],
          ),
            Divider(),
          GridView.count(
            shrinkWrap: true,
            physics:   NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            children: List.generate(
              12,
                  (i) => Card(
                child: Center(child: Icon(Icons.image, size: 30)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CallsPage extends StatelessWidget {
    _CallsPage();

  @override
  Widget build(BuildContext context) {
    final items = List.generate(12, (i) => 'Call ${i + 1}');
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) =>   Divider(height: 1),
      itemBuilder: (_, i) {
        return ListTile(
          leading:   CircleAvatar(child: Icon(Icons.call)),
          title: Text(items[i]),
          subtitle:   Text('Yesterday, 10:30 PM'),
          trailing: IconButton(icon:   Icon(Icons.phone), onPressed: () {}),
        );
      },
    );
  }
}

class _SettingsPage extends StatelessWidget {
    _SettingsPage();

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    bool notifications = true;

    return StatefulBuilder(
      builder: (context, setLocal) {
        return ListView(
          padding:   EdgeInsets.all(12),
          children: [
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    value: themeProvider.mode == ThemeMode.dark,
                    onChanged: (v) => themeProvider.setMode(v ? ThemeMode.dark : ThemeMode.light),
                    title:   Text('Dark Mode'),
                    secondary:   Icon(Icons.dark_mode),
                  ),
                  CheckboxListTile(
                    value: notifications,
                    onChanged: (v) => setLocal(() => notifications = v ?? true),
                    title:   Text('Notifications'),
                  ),
                ],
              ),
            ),
              SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading:   Icon(Icons.palette),
                    title:   Text('Theme mode'),
                    subtitle: Text(themeProvider.mode.name),
                  ),
                    Divider(),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () => themeProvider.setMode(ThemeMode.system),
                          child:   Text('System'),
                        ),
                      ),
                      Expanded(
                        child: TextButton(
                          onPressed: () => themeProvider.setMode(ThemeMode.light),
                          child:   Text('Light'),
                        ),
                      ),
                      Expanded(
                        child: TextButton(
                          onPressed: () => themeProvider.setMode(ThemeMode.dark),
                          child:   Text('Dark'),
                        ),
                      ),
                    ],
                  ),
                    SizedBox(height: 8),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SimpleListPage extends StatelessWidget {
  final String title;
  _SimpleListPage({required this.title});

  @override
  Widget build(BuildContext context) {
    final data = List.generate(8, (i) => '$title item ${i + 1}');

    return AnimationLimiter(
      child: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, i) {
          return AnimationConfiguration.staggeredList(
            position: i,
            duration: const Duration(milliseconds: 300),
            child: FadeInAnimation(
              child: ListTile(title: Text(data[i])),
            ),
          );
        },
      ),
    );
  }
}

