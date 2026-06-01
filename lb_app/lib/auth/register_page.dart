import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() =>
      _RegisterPageState();
}

class _RegisterPageState
    extends State<RegisterPage> {
  final _formKey =
      GlobalKey<FormState>();

  final _nameCtrl =
      TextEditingController();

  final _emailCtrl =
      TextEditingController();

  final _phoneCtrl =
      TextEditingController();

  final _passCtrl =
      TextEditingController();

  final _confirmPassCtrl =
      TextEditingController();

  bool _obscure = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    _confirmPassCtrl.dispose();
    super.dispose();
  }

  // =========================
  // REGISTER FIREBASE
  // =========================
  Future<void> _register() async {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email:
            _emailCtrl.text.trim(),
        password:
            _passCtrl.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Pendaftaran berhasil!',
          ),
          backgroundColor:
              Colors.green,
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const LoginPage(),
        ),
      );
    } on FirebaseAuthException catch (e) {
      String message =
          'Registrasi gagal';

      if (e.code ==
          'email-already-in-use') {
        message =
            'Email sudah digunakan';
      } else if (e.code ==
          'invalid-email') {
        message =
            'Format email tidak valid';
      } else if (e.code ==
          'weak-password') {
        message =
            'Password terlalu lemah';
      }

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Terjadi kesalahan: $e',
          ),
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

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Color(0xFF003566),
          ),

          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 24,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                const SizedBox(
                    height: 12),

                const Text(
                  'Daftar Akun',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight:
                        FontWeight.bold,
                    color:
                        Color(0xFF003566),
                  ),
                ),

                const SizedBox(
                    height: 8),

                const Text(
                  'Buat akun baru untuk mengakses LaPak Bantul',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(
                    height: 32),

                // =========================
                // NAMA
                // =========================
                TextFormField(
                  controller:
                      _nameCtrl,

                  decoration:
                      _inputDecor(
                    'Nama Lengkap',
                    Icons.person_outline,
                  ),

                  validator: (v) {
                    if (v == null ||
                        v.isEmpty) {
                      return 'Nama tidak boleh kosong';
                    }

                    return null;
                  },
                ),

                const SizedBox(
                    height: 16),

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
                    Icons.email_outlined,
                  ),

                  validator: (v) {
                    if (v == null ||
                        !v.contains('@')) {
                      return 'Masukkan email yang valid';
                    }

                    return null;
                  },
                ),

                const SizedBox(
                    height: 16),

                // =========================
                // PHONE
                // =========================
                TextFormField(
                  controller:
                      _phoneCtrl,

                  keyboardType:
                      TextInputType.phone,

                  decoration:
                      _inputDecor(
                    'Nomor Telepon',
                    Icons.phone_outlined,
                  ),

                  validator: (v) {
                    if (v == null ||
                        v.length < 10) {
                      return 'Nomor telepon tidak valid';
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
                        v.length < 6) {
                      return 'Kata sandi minimal 6 karakter';
                    }

                    return null;
                  },
                ),

                const SizedBox(
                    height: 16),

                // =========================
                // CONFIRM PASSWORD
                // =========================
                TextFormField(
                  controller:
                      _confirmPassCtrl,

                  obscureText:
                      _obscureConfirm,

                  decoration:
                      _inputDecor(
                    'Konfirmasi Kata Sandi',
                    Icons.lock_outline,
                  ).copyWith(
                    suffixIcon:
                        IconButton(
                      icon: Icon(
                        _obscureConfirm
                            ? Icons
                                .visibility_off_outlined
                            : Icons
                                .visibility_outlined,
                      ),

                      onPressed: () {
                        setState(() {
                          _obscureConfirm =
                              !_obscureConfirm;
                        });
                      },
                    ),
                  ),

                  validator: (v) {
                    if (v !=
                        _passCtrl.text) {
                      return 'Kata sandi tidak cocok';
                    }

                    return null;
                  },
                ),

                const SizedBox(
                    height: 32),

                // =========================
                // BUTTON REGISTER
                // =========================
                SizedBox(
                  width:
                      double.infinity,
                  height: 52,

                  child: ElevatedButton(
                    onPressed:
                        _isLoading
                            ? null
                            : _register,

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
                        ? const CircularProgressIndicator(
                            color:
                                Colors.white,
                          )
                        : const Text(
                            'Daftar',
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
                    height: 24),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment
                          .center,

                  children: [
                    const Text(
                      'Sudah punya akun? ',
                      style: TextStyle(
                        color:
                            Colors.grey,
                      ),
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.pop(
                            context);
                      },

                      child: const Text(
                        'Masuk',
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

                const SizedBox(
                    height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // =========================
  // INPUT DECORATION
  // =========================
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