import 'package:flutter/material.dart';
import '../auth/auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _auth = AuthService();
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';
  bool loading = false;
  String? error;

  void _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { loading = true; error = null; });
    try {
      await _auth.signIn(email.trim(), password);
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      setState(() { error = e.toString(); });
    } finally {
      if (mounted) setState(() { loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entrar')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          Form(
            key: _formKey,
            child: Column(children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email'),
                onChanged: (v) => email = v,
                validator: (v) => v!=null && v.contains('@') ? null : 'Email inválido',
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Senha'),
                onChanged: (v) => password = v,
                obscureText: true,
                validator: (v) => v!=null && v.length>=6 ? null : 'Senha inválida',
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: loading ? null : _login,
                child: loading ? const CircularProgressIndicator() : const Text('Entrar'),
              ),
              if (error != null) Padding(padding: const EdgeInsets.only(top:12), child: Text(error!, style: const TextStyle(color: Colors.red))),
            ]),
          )
        ],),
      ),
    );
  }
}
