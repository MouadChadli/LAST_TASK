import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../auth/sign_in.dart';

class MyAccountPage extends StatelessWidget {
  const MyAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Account')),
      body: const Padding(
        padding: EdgeInsets.all(20.0),
        child: MyAccountContent(), 
      ),
    );
  }
}


class MyAccountContent extends StatefulWidget {
  const MyAccountContent({super.key});

  @override
  State<MyAccountContent> createState() => _MyAccountContentState();
}

class _MyAccountContentState extends State<MyAccountContent> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _loading = false;

  @override
  void initState() {
    super.initState();
    final user = Supabase.instance.client.auth.currentUser;
    if (user != null) {
      _nameController.text = user.userMetadata?['name'] ?? '';
      _emailController.text = user.email ?? '';
    }
  }

  Future<void> _saveChanges() async {
    setState(() => _loading = true);
    try {
      final updates = UserAttributes(
        email: _emailController.text.trim().isNotEmpty ? _emailController.text.trim() : null,
        password: _passwordController.text.trim().isNotEmpty ? _passwordController.text.trim() : null,
        data: {
          'name': _nameController.text.trim(),
        },
      );

      await Supabase.instance.client.auth.updateUser(updates);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully')),
      );
      _passwordController.clear();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _logout() async {
    await Supabase.instance.client.auth.signOut();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => SignIn()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('My Account', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
          const SizedBox(height: 16),

          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: _passwordController,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'New Password (leave blank to keep same)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 18),

          ElevatedButton(
            onPressed: _loading ? null : _saveChanges,
            style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
            child: _loading ? const CircularProgressIndicator(color: Colors.white) : const Text('Save Changes'),
          ),

          const SizedBox(height: 12),

          OutlinedButton(
            onPressed: _logout,
            style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }
}
