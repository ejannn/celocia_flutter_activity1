import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _rememberMe = false;
  bool _obscurePassword = true;

  void _login() {
    if (_formKey.currentState!.validate()) {
      final username = _usernameController.text;
      final password = _passwordController.text;

      debugPrint('Username: $username');
      debugPrint('Password: $password');
      debugPrint('Remember Me: $_rememberMe');

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DashboardScreen()),
      );
    }
  }

  // ✅ OR divider
  Widget _orDivider() {
    return Row(
      children: const [
        Expanded(child: Divider()),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text('OR'),
        ),
        Expanded(child: Divider()),
      ],
    );
  }

  // ✅ Social login buttons (UI only)
  Widget _socialLoginButtons() {
    return Column(
      children: [
        // Google Button
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.g_mobiledata, size: 32),
            label: const Text('Continue with Google'),
            onPressed: () {
              debugPrint('Google login pressed');
            },
          ),
        ),

        const SizedBox(height: 12),

        // Facebook Button
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(
                255,
                255,
                255,
                255,
              ), // Facebook Blue
              foregroundColor: const Color.fromARGB(255, 0, 0, 0),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(
              Icons.facebook,
              color: Color.fromARGB(255, 136, 111, 247),
            ),
            label: const Text('Continue with Facebook'),
            onPressed: () {
              debugPrint('Facebook login pressed');
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'CALIX',
                  style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
                ),

                // Username
                TextFormField(
                  style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                  controller: _usernameController,

                  decoration: InputDecoration(
                    fillColor: Color.fromARGB(255, 210, 229, 255),
                    filled: true,
                    labelText: 'Username',
                    labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),

                    prefixIcon: const Icon(Icons.person),
                    prefixIconColor: Color.fromARGB(255, 0, 0, 0),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Username is required'
                      : null,
                ),
                const SizedBox(height: 12),

                // Password
                TextFormField(
                  style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    fillColor: const Color.fromARGB(255, 210, 229, 255),
                    filled: true,
                    labelText: 'Password',
                    labelStyle: const TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),

                    prefixIcon: const Icon(Icons.lock),
                    prefixIconColor: const Color.fromARGB(255, 0, 0, 0),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: const Color.fromARGB(255, 0, 0, 0),
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // Remember Me
                Row(
                  children: [
                    Checkbox(
                      value: _rememberMe,
                      onChanged: (value) {
                        setState(() {
                          _rememberMe = value ?? false;
                        });
                      },
                    ),
                    const Text('Remember Me'),
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Forgot Password?'),
                      style: TextButton.styleFrom(
                        foregroundColor: const Color.fromARGB(
                          255,
                          105,
                          79,
                          255,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Login Button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _login,
                    child: const Text('Login', style: TextStyle(fontSize: 16)),
                  ),
                ),

                const SizedBox(height: 24),
                _orDivider(),
                const SizedBox(height: 24),
                _socialLoginButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
