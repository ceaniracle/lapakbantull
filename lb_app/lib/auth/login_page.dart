import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../services/auth_service.dart';
import '../../main_navigation.dart';
import 'register_page.dart';
import 'forgot_password_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() =>
      _LoginPageState();
}

class _LoginPageState
    extends State<LoginPage> {
  final _formKey =
      GlobalKey<FormState>();

  final _emailCtrl =
      TextEditingController();

  final _passCtrl =
      TextEditingController();

  bool _obscure = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  // =========================
  // LOGIN EMAIL PASSWORD
  // =========================
  Future<void> _login() async {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email:
            _emailCtrl.text.trim(),
        password:
            _passCtrl.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
              Text('Login berhasil'),
          backgroundColor:
              Colors.green,
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const MainNavigation(),
        ),
      );
    } on FirebaseAuthException catch (e) {
      String message =
          'Login gagal';

      if (e.code ==
          'user-not-found') {
        message =
            'Email tidak ditemukan';
      } else if (e.code ==
          'wrong-password') {
        message =
            'Password salah';
      } else if (e.code ==
          'invalid-email') {
        message =
            'Format email tidak valid';
      } else if (e.code ==
          'invalid-credential') {
        message =
            'Email atau password salah';
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor:
              Colors.red,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Terjadi kesalahan: $e',
          ),
          backgroundColor:
              Colors.red,
        ),
      );
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // =========================
  // LOGIN GOOGLE
  // =========================
  Future<void>
      _loginWithGoogle() async {
    try {
      setState(() {
        _isLoading = true;
      });

      final user =
          await AuthService
              .signInWithGoogle();

      if (user != null && mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(
          SnackBar(
            content: Text(
              'Login Google berhasil: ${user.email}',
            ),
            backgroundColor:
                Colors.green,
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const MainNavigation(),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Google login gagal: $e',
          ),
          backgroundColor:
              Colors.red,
        ),
      );
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.all(24),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                const SizedBox(
                    height: 40),

                // =========================
                // LOGO
                // =========================
                Center(
                  child: Container(
                    width: 72,
                    height: 72,

                    decoration:
                        const BoxDecoration(
                      color:
                          Color(0xFF003566),
                      shape:
                          BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons
                          .storefront,
                      color:
                          Colors.white,
                      size: 34,
                    ),
                  ),
                ),

                const SizedBox(
                    height: 24),

                const Center(
                  child: Text(
                    'Masuk',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight:
                          FontWeight.bold,
                      color:
                          Color(0xFF003566),
                    ),
                  ),
                ),

                const SizedBox(
                    height: 8),

                const Center(
                  child: Text(
                    'Selamat datang kembali di LaPak Bantul',
                    textAlign:
                        TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color:
                          Colors.grey,
                    ),
                  ),
                ),

                const SizedBox(
                    height: 40),

                // =========================
                // EMAIL
                // =========================
                TextFormField(
                  controller:
                      _emailCtrl,

                  keyboardType:
                      TextInputType
                          .emailAddress,

                  decoration:
                      _inputDecor(
                    'Email',
                    Icons
                        .email_outlined,
                  ),

                  validator: (v) {
                    if (v == null ||
                        v.isEmpty) {
                      return 'Email tidak boleh kosong';
                    }

                    if (!v.contains('@')) {
                      return 'Masukkan email yang valid';
                    }

                    return null;
                  },
                ),

                const SizedBox(
                    height: 16),

                // =========================
                // PASSWORD
                // =========================
                TextFormField(
                  controller:
                      _passCtrl,

                  obscureText:
                      _obscure,

                  decoration:
                      _inputDecor(
                    'Kata Sandi',
                    Icons.lock_outline,
                  ).copyWith(
                    suffixIcon:
                        IconButton(
                      icon: Icon(
                        _obscure
                            ? Icons
                                .visibility_off_outlined
                            : Icons
                                .visibility_outlined,
                      ),

                      onPressed: () {
                        setState(() {
                          _obscure =
                              !_obscure;
                        });
                      },
                    ),
                  ),

                  validator: (v) {
                    if (v == null ||
                        v.isEmpty) {
                      return 'Password tidak boleh kosong';
                    }

                    if (v.length < 6) {
                      return 'Kata sandi minimal 6 karakter';
                    }

                    return null;
                  },
                ),

                const SizedBox(
                    height: 12),

                // =========================
                // FORGOT PASSWORD
                // =========================
                Align(
                  alignment:
                      Alignment
                          .centerRight,

                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const ForgotPasswordPage(),
                        ),
                      );
                    },

                    child: const Text(
                      'Lupa kata sandi?',
                      style: TextStyle(
                        color:
                            Color(0xFF003566),
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                    height: 24),

                // =========================
                // LOGIN BUTTON
                // =========================
                SizedBox(
                  width:
                      double.infinity,
                  height: 52,

                  child: ElevatedButton(
                    onPressed:
                        _isLoading
                            ? null
                            : _login,

                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          const Color(
                              0xFF003566),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                                12),
                      ),
                    ),

                    child: _isLoading
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child:
                                CircularProgressIndicator(
                              color:
                                  Colors.white,
                              strokeWidth:
                                  2.5,
                            ),
                          )
                        : const Text(
                            'Masuk',
                            style:
                                TextStyle(
                              fontSize:
                                  16,
                              fontWeight:
                                  FontWeight
                                      .bold,
                              color:
                                  Colors
                                      .white,
                            ),
                          ),
                  ),
                ),

                const SizedBox(
                    height: 16),

                // =========================
                // GOOGLE LOGIN
                // =========================
                SizedBox(
                  width:
                      double.infinity,
                  height: 52,

                  child:
                      OutlinedButton.icon(
                    onPressed:
                        _isLoading
                            ? null
                            : _loginWithGoogle,

                    icon: const FaIcon(
                      FontAwesomeIcons
                          .google,
                      color:
                          Colors.red,
                      size: 20,
                    ),

                    label: const Text(
                      'Masuk dengan Google',
                      style: TextStyle(
                        color:
                            Colors.black87,
                        fontWeight:
                            FontWeight
                                .w600,
                      ),
                    ),

                    style:
                        OutlinedButton
                            .styleFrom(
                      side: BorderSide(
                        color: Colors
                            .grey
                            .shade300,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                                12),
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                    height: 32),

                // =========================
                // REGISTER
                // =========================
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment
                          .center,

                  children: [
                    const Text(
                      'Belum punya akun? ',
                      style: TextStyle(
                        color:
                            Colors.grey,
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const RegisterPage(),
                          ),
                        );
                      },

                      child: const Text(
                        'Daftar',
                        style: TextStyle(
                          color:
                              Color(0xFF003566),
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecor(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,

      prefixIcon: Icon(
        icon,
        color:
            const Color(0xFF003566),
      ),

      border: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
                12),
      ),

      focusedBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
                12),

        borderSide:
            const BorderSide(
          color:
              Color(0xFF003566),
          width: 2,
        ),
      ),
    );
  }
}
