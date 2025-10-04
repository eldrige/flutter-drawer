import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Drawer Widget Demo'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  bool _showName = false;

  void _toggleCounter() {
    setState(() {
      _showName = !_showName;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
        title: Text(widget.title),
      ),
      drawer: const GmailStyleDrawer(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          const SizedBox(height: 16),
          const SizedBox(height: 24),
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  if (_showName) const Text('Hello World: Apoh Eldrige'),
                  Text(
                    '$_counter',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _toggleCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

/// Gmail-like navigation drawer
class GmailStyleDrawer extends StatelessWidget {
  const GmailStyleDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      width: MediaQuery.of(context).size.width * 0.85,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: <Widget>[
            _buildHeader(context),
            const SizedBox(height: 12),
            _statusTile(context),
            _addStatusTile(context),
            const Divider(height: 24),
            _allInboxesTile(context),
            const SizedBox(height: 8),
            _inboxSection(context),
            const SizedBox(height: 8),
            const Divider(height: 24),
            _miscSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: <Widget>[
        const Icon(Icons.mail, color: Colors.red, size: 28),
        const SizedBox(width: 12),
        const Text(
          'Gmail',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        const Spacer(),
        const CircleAvatar(radius: 18, child: Icon(Icons.person, size: 18)),
      ],
    );
  }

  Widget _statusTile(BuildContext context) {
    return ListTile(
      dense: true,
      leading: const _StatusDot(color: Colors.green),
      title: const Text('Active'),
      trailing: const Icon(Icons.keyboard_arrow_up_rounded),
      onTap: () {},
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _addStatusTile(BuildContext context) {
    return ListTile(
      dense: true,
      leading: const Icon(Icons.edit_outlined),
      title: const Text('Add a status'),
      onTap: () {},
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _allInboxesTile(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        leading: const Icon(Icons.all_inbox_rounded, color: Colors.red),
        title: const Text(
          'All inboxes',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        trailing: const Text(
          '99+',
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        onTap: () {},
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }

  Widget _inboxSection(BuildContext context) {
    return Column(
      children: <Widget>[
        _tile(
          icon: Icons.inbox_rounded,
          label: 'Primary',
          trailing: const Text('99+'),
        ),
        _tile(
          icon: Icons.group_outlined,
          label: 'Social',
          trailing: const _NewBadge(text: '4 new', color: Colors.blue),
        ),
        _tile(
          icon: Icons.local_offer_outlined,
          label: 'Promotions',
          trailing: const _NewBadge(text: '8 new', color: Colors.green),
        ),
      ],
    );
  }

  Widget _miscSection(BuildContext context) {
    return Column(
      children: <Widget>[
        _tile(icon: Icons.star_border_rounded, label: 'Starred'),
        _tile(icon: Icons.snooze_outlined, label: 'Snoozed'),
        _tile(
          icon: Icons.label_important_outline_rounded,
          label: 'Important',
          trailing: const Text('99+'),
        ),
        _tile(icon: Icons.send_outlined, label: 'Sent'),
        _tile(icon: Icons.schedule_send_outlined, label: 'Scheduled'),
        _tile(icon: Icons.outbox_outlined, label: 'Outbox'),
        _tile(
          icon: Icons.drafts_outlined,
          label: 'Drafts',
          trailing: const Text('15'),
        ),
        _tile(icon: Icons.mail_outline_rounded, label: 'All mail'),
      ],
    );
  }

  Widget _tile({
    required IconData icon,
    required String label,
    Widget? trailing,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      trailing: trailing,
      contentPadding: EdgeInsets.zero,
      onTap: () {},
      dense: true,
      visualDensity: const VisualDensity(horizontal: -2, vertical: -2),
    );
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _NewBadge extends StatelessWidget {
  const _NewBadge({required this.text, required this.color});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
