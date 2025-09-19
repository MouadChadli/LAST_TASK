import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../auth/sign_in.dart';
import 'my_account_page.dart'; 

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _selectedIndex = 0; 

  final List<Map<String, dynamic>> _menu = [
    {'icon': Icons.person, 'title': 'My Account'},
    {'icon': Icons.location_on, 'title': 'Address'},
    {'icon': Icons.local_offer, 'title': 'Offers & Promos'},
    {'icon': Icons.favorite, 'title': 'Your Favorites'},
    {'icon': Icons.history, 'title': 'Order History'},
    {'icon': Icons.help, 'title': 'Help Center'},
  ];

  Future<void> _logout() async {
    await Supabase.instance.client.auth.signOut();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => SignIn()),
      (route) => false,
    );
  }

  Widget _buildMenuItem(int index) {
    final item = _menu[index];
    final selected = index == _selectedIndex;
    return ListTile(
      leading: Icon(item['icon'], color: selected ? Colors.deepPurple : Colors.grey),
      title: Text(item['title'],
          style: TextStyle(
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          )),
      trailing: const Icon(Icons.chevron_right, size: 18),
      onTap: () {
        setState(() => _selectedIndex = index);
      },
    );
  }

  Widget _rightContent() {
    
    switch (_selectedIndex) {
      case 0:
        return const MyAccountContent(); 
      default:
        return Center(
          child: Text(
            _menu[_selectedIndex]['title'],
            style: const TextStyle(fontSize: 20, color: Colors.grey),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: LayoutBuilder(builder: (context, constraints) {
        
        if (constraints.maxWidth >= 720) {
          return Row(
            children: [
              Container(
                width: 300,
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    Row(
                      children: [
                        const CircleAvatar(radius: 36, child: Icon(Icons.person, size: 36)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                Supabase.instance.client.auth.currentUser?.userMetadata?['name'] ?? 'User',
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                Supabase.instance.client.auth.currentUser?.email ?? '',
                                style: const TextStyle(color: Colors.grey),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Divider(),
                    
                    Expanded(
                      child: ListView.separated(
                        itemCount: _menu.length,
                        itemBuilder: (_, i) => _buildMenuItem(i),
                        separatorBuilder: (_, __) => const Divider(height: 1),
                      ),
                    ),
                    const Divider(),
                    
                    ListTile(
                      leading: const Icon(Icons.logout, color: Colors.red),
                      title: const Text('Logout', style: TextStyle(color: Colors.red)),
                      onTap: _logout,
                    ),
                  ],
                ),
              ),

              
              const VerticalDivider(width: 1),

              
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: _rightContent(),
                ),
              ),
            ],
          );
        }

        
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                const CircleAvatar(radius: 36, child: Icon(Icons.person, size: 36)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Supabase.instance.client.auth.currentUser?.userMetadata?['name'] ?? 'User',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        Supabase.instance.client.auth.currentUser?.email ?? '',
                        style: const TextStyle(color: Colors.grey),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: _logout,
                  icon: const Icon(Icons.logout, color: Colors.red),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            ...List.generate(
              _menu.length,
              (i) => ListTile(
                leading: Icon(_menu[i]['icon'], color: Colors.deepPurple),
                title: Text(_menu[i]['title']),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  if (i == 0) {
                    
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MyAccountPage()),
                    );
                  } else {
                    
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Scaffold(
                          appBar: AppBar(title: Text(_menu[i]['title'])),
                          body: Center(child: Text('Coming soon: ${_menu[i]['title']}')),
                        ),
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}
