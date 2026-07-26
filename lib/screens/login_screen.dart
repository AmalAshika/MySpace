import 'package:flutter/material.dart';
import 'register_screen.dart';
import '../main_navigation.dart';
import '../widgets/auth_card.dart';
import '../services/shared_pref_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  bool _passwordVisible = false;

  String? _emailError;
  String? _passwordError;

  bool _isValidEmail(String value) {
    return RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    ).hasMatch(value);
  }

  bool _isValidPassword(String value) {
    return value.length >= 6;
  }

  Future<void> _validateAndSubmit() async {
    final email = _emailController.text.trim();
    final password =
        _passwordController.text.trim();

    setState(() {
      _emailError = email.isEmpty ||
              !_isValidEmail(email)
          ? 'Please enter a valid email address'
          : null;

      _passwordError = password.isEmpty ||
              !_isValidPassword(password)
          ? 'Password must be at least 6 characters'
          : null;
    });

    if (_emailError == null &&
        _passwordError == null) {
      final name = email.split('@').first;

      await SharedPrefService().saveLogin(true);

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => MainNavigation(
            userName: name,
            userEmail: email,
            isLogin: true,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F766E),
              Color(0xFF14B8A6),
              Color(0xFFF8FAFC),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.all(24),
            child: Column(
              children: [
                                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.22),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding:
                                const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white
                                  .withOpacity(0.2),
                              borderRadius:
                                  BorderRadius.circular(
                                      14),
                            ),
                            child: const Icon(
                              Icons.lock_outline,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              'Secure access',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight:
                                    FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Welcome back to your elegant workspace',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white,
                          fontWeight:
                              FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: const [
                          _FeatureChip('Secure'),
                          _FeatureChip('Fast'),
                          _FeatureChip('Modern'),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                AuthCard(
                  child: Column(
                    mainAxisSize:
                        MainAxisSize.min,
                    children: [
                      Container(
                        padding:
                            const EdgeInsets.all(
                                14),
                        decoration:
                            const BoxDecoration(
                          color: Color(
                              0xFFECFDF5),
                          shape:
                              BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person_outline,
                          size: 34,
                          color:
                              Color(0xFF0F766E),
                        ),
                      ),

                      const SizedBox(height: 18),

                      const Text(
                        'Sign in',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight:
                              FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Use your account details to continue',
                        style: TextStyle(
                          color: Colors
                              .grey.shade600,
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 24),
                                            TextField(
                        controller: _emailController,
                        keyboardType:
                            TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          prefixIcon:
                              const Icon(Icons.email),
                          errorText: _emailError,
                          enabledBorder:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(
                                    12),
                            borderSide: BorderSide(
                              color:
                                  Colors.grey.shade300,
                            ),
                          ),
                          focusedBorder:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(
                                    12),
                            borderSide:
                                const BorderSide(
                              color:
                                  Color(0xFF0F766E),
                              width: 1.6,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      TextField(
                        controller:
                            _passwordController,
                        obscureText:
                            !_passwordVisible,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon:
                              const Icon(Icons.lock),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _passwordVisible
                                  ? Icons.visibility
                                  : Icons
                                      .visibility_off,
                            ),
                            onPressed: () {
                              setState(() {
                                _passwordVisible =
                                    !_passwordVisible;
                              });
                            },
                          ),
                          errorText:
                              _passwordError,
                          enabledBorder:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(
                                    12),
                            borderSide: BorderSide(
                              color:
                                  Colors.grey.shade300,
                            ),
                          ),
                          focusedBorder:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(
                                    12),
                            borderSide:
                                const BorderSide(
                              color:
                                  Color(0xFF0F766E),
                              width: 1.6,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(
                                    0xFF0F766E),
                            foregroundColor:
                                Colors.white,
                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(14),
                            ),
                          ),
                          onPressed:
                              _validateAndSubmit,
                          child: const Text(
                            'Sign In',
                            style: TextStyle(
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                                            const SizedBox(height: 10),

                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const RegisterScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Create a new account',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class _FeatureChip extends StatelessWidget {
  final String label;

  const _FeatureChip(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}