import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // TODO: Add text editing controllers (101)
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    // Jangan lupa dispose controller
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          children: <Widget>[
            const SizedBox(height: 80.0),
            Column(
              children: <Widget>[
                Image.asset('assets/logo.png', height: 80),
                const SizedBox(height: 16.0),
                const Text('Welcome to I:dol!'),
              ],
            ),
            const SizedBox(height: 120.0),

            // [Username]
            TextField(
              controller: _usernameController, // controller ditetapkan (101)
              decoration: const InputDecoration(
                filled: true,
                labelText: 'Username',
              ),
            ),

            // spacer
            const SizedBox(height: 12.0),

            // [Password]
            TextField(
              controller: _passwordController, // controller ditetapkan (101)
              decoration: const InputDecoration(
                filled: true,
                labelText: 'Password',
              ),
              obscureText: true,
            ),

            const SizedBox(height: 24.0),

            // TODO: Add button bar (101)
            OverflowBar(
              alignment: MainAxisAlignment.end,
              children: <Widget>[
                // [CANCEL]
                TextButton(
                  child: const Text('CANCEL'),
                  onPressed: () {
                    // TODO: Clear the text fields (101)
                    _usernameController.clear();
                    _passwordController.clear();
                  },
                ),

                // [NEXT]
                ElevatedButton(
                  child: const Text('NEXT'),
                  onPressed: () {
                    // TODO: Show the next page (101)
                    // Kita gunakan pop agar rute sebelumnya (home) menjadi terlihat kembali
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
