import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // Simulasi proses autentikasi (ganti dengan backend atau Firebase nanti)
    await Future.delayed(const Duration(milliseconds: 700));

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    // Contoh kredensial demo: email 'admin' atau 'ahmad.afifi@example.com' dan password 'password'
    final bool success = (email == 'admin' || email == 'ahmad.afifi@example.com') && password == 'password';

    setState(() => _isLoading = false);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Login berhasil — selamat datang!'),
        backgroundColor: Colors.green,
      ));
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Email atau password salah.'),
        backgroundColor: Colors.redAccent,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: LayoutBuilder(builder: (context, constraints) {
            final maxW = constraints.maxWidth < 680 ? constraints.maxWidth * 0.95 : 720.0;
            final isSmall = constraints.maxWidth < 480;

            return ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxW),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // main card
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 28.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 64), // space for logo overlap
                            Text(
                              "Masuk ke Akun Anda",
                              style: TextStyle(fontSize: isSmall ? 18 : 22, fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Gunakan email atau username untuk masuk",
                              style: TextStyle(color: Colors.grey[700]),
                            ),
                            const SizedBox(height: 18),
                            CustomTextField(
                              controller: _emailController,
                              icon: Icons.person,
                              label: "Email atau Username",
                              validator: (val) => val!.isEmpty ? 'Email tidak boleh kosong' : null,
                            ),
                            const SizedBox(height: 12),
                            CustomTextField(
                              controller: _passwordController,
                              icon: Icons.lock,
                              label: "Password",
                              obscureText: true,
                              validator: (val) => val!.isEmpty ? 'Password tidak boleh kosong' : null,
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextButton(
                                  onPressed: () {},
                                  child: const Text('Lupa password?', style: TextStyle(color: Colors.blueAccent)),
                                ),
                                TextButton(
                                  onPressed: () {},
                                  child: const Text('Daftar', style: TextStyle(color: Colors.grey)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: _isLoading ? null : _login,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blueAccent,
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                                child: _isLoading
                                    ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)))
                                    : const Text('Masuk', style: TextStyle(color: Colors.white, fontSize: 16)),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Row(
                              children: const [
                                Expanded(child: Divider()),
                                Padding(padding: EdgeInsets.symmetric(horizontal: 8.0), child: Text('atau')),
                                Expanded(child: Divider()),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Tombol Google (menggunakan ikon lokal / Material fallback)
                                InkWell(
                                  onTap: () {},
                                  borderRadius: BorderRadius.circular(24),
                                  child: CircleAvatar(
                                    radius: 20,
                                    backgroundColor: Colors.white,
                                    child: Icon(Icons.alternate_email, color: Colors.redAccent, size: 20),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                // Tombol Facebook
                                InkWell(
                                  onTap: () {},
                                  borderRadius: BorderRadius.circular(24),
                                  child: CircleAvatar(
                                    radius: 20,
                                    backgroundColor: const Color(0xFF1877F2),
                                    child: const Icon(Icons.facebook, color: Colors.white, size: 20),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // logo avatar overlapping top
                  Positioned(
                    top: -36,
                    left: (maxW / 2) - 36,
                    child: CircleAvatar(
                      radius: 36,
                      backgroundColor: Colors.white,
                      backgroundImage: const AssetImage('assets/profile.jpg'),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
