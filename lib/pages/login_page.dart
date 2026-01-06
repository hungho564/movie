import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'movie_list_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _user = TextEditingController();
  final _pass = TextEditingController();

  bool _uErr = false, _pErr = false, _loading = false;
  String _msg = '';

  Future<void> _login() async {
    final u = _user.text.trim();
    final p = _pass.text.trim();

    setState(() {
      _uErr = u == '';
      _pErr = p == '';
      _msg = '';
    });
    if (_uErr || _pErr) return;

    setState(() => _loading = true);

    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('user_$u');

    if ((saved != null && saved == p) || (u == 'user' && p == '123')) {
      await prefs.setString('currentUser', u);
      await prefs.setBool('loggedIn', true);

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MovieListPage()),
      );
    } else {
      setState(() => _msg = 'Sai tài khoản hoặc mật khẩu');
    }

    setState(() => _loading = false);
  }

  Widget _input(TextEditingController c, String t, IconData i, bool e,
      {bool pw = false}) {
    return TextField(
      controller: c,
      obscureText: pw,
      decoration: InputDecoration(
        labelText: t,
        prefixIcon: Icon(i, color: Colors.indigo),
        errorText: e ? 'Không được để trống' : null,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.indigo),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.movie_creation_rounded,
                  size: 96, color: Colors.indigo),
              const SizedBox(height: 20),
              const Text('Cinema Booking',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),

              _input(_user, 'Tài khoản', Icons.person, _uErr),
              const SizedBox(height: 16),
              _input(_pass, 'Mật khẩu', Icons.lock, _pErr, pw: true),

              if (_msg != '')
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(_msg,
                      style: const TextStyle(
                          color: Colors.red, fontWeight: FontWeight.bold)),
                ),

              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _loading ? null : _login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  child: _loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('ĐĂNG NHẬP',
                          style: TextStyle(color: Colors.white)),
                ),
              ),

              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Chưa có tài khoản? '),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const RegisterPage()),
                    ),
                    child: const Text('Đăng ký ngay',
                        style: TextStyle(
                            color: Colors.indigo,
                            fontWeight: FontWeight.bold)),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
