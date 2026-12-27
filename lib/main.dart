import 'package:flutter/material.dart';

void main() => runApp(const DesiSocialApp());

const green = Color(0xFF087A45);
const darkGreen = Color(0xFF075B35);

class DesiSocialApp extends StatelessWidget {
  const DesiSocialApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Desi Social',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: green),
          scaffoldBackgroundColor: const Color(0xFFF6FAF7),
          useMaterial3: true,
        ),
        home: const WelcomeScreen(),
      );
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(26),
            child: Column(
              children: [
                const Spacer(),
                Container(
                  width: 104,
                  height: 104,
                  decoration: BoxDecoration(
                    color: green,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Center(
                    child: Text(
                      'DS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Desi Social',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Connect • Share • Celebrate',
                  style: TextStyle(color: Colors.black54, fontSize: 15),
                ),
                const SizedBox(height: 44),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    ),
                    child: const Text('Login'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CreateAccountScreen(),
                      ),
                    ),
                    child: const Text('Create New Account'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _info(
                      context,
                      'Google sign-in ko Firebase configuration ke baad enable kiya jayega.',
                    ),
                    icon: const Icon(Icons.g_mobiledata, size: 28),
                    label: const Text('Continue with Google'),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RecoveryScreen()),
                  ),
                  child: const Text('Forgot Password?'),
                ),
                const Spacer(),
                const Text(
                  'Your people. Your stories. Your Desi Social.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black45, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      );
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool phoneMode = true;
  final id = TextEditingController();
  final secret = TextEditingController();

  @override
  void dispose() {
    id.dispose();
    secret.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Login')),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Welcome back!',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
            const SizedBox(height: 8),
            const Text('Choose how you want to sign in.'),
            const SizedBox(height: 24),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(
                  value: true,
                  label: Text('Mobile + OTP'),
                  icon: Icon(Icons.phone_android),
                ),
                ButtonSegment(
                  value: false,
                  label: Text('Username'),
                  icon: Icon(Icons.person),
                ),
              ],
              selected: {phoneMode},
              onSelectionChanged: (v) => setState(() => phoneMode = v.first),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: id,
              keyboardType:
                  phoneMode ? TextInputType.phone : TextInputType.text,
              decoration: InputDecoration(
                labelText: phoneMode ? 'Mobile number' : 'Username',
                prefixIcon: Icon(phoneMode ? Icons.phone : Icons.person),
                border: const OutlineInputBorder(),
              ),
            ),
            if (!phoneMode) ...[
              const SizedBox(height: 14),
              TextField(
                controller: secret,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => _info(
                context,
                phoneMode
                    ? 'OTP login ko secure backend se connect karna baaki hai.'
                    : 'Password authentication ko secure backend se connect karna baaki hai.',
              ),
              child: Text(phoneMode ? 'Send OTP' : 'Login'),
            ),
            TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RecoveryScreen()),
              ),
              child: const Text('Forgot Password?'),
            ),
          ],
        ),
      );
}

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Create account')),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Join Desi Social',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
            const SizedBox(height: 20),
            const _Field('Full name', Icons.badge),
            const SizedBox(height: 12),
            const _Field('Username', Icons.person),
            const SizedBox(height: 12),
            const _Field('Mobile number', Icons.phone,
                type: TextInputType.phone),
            const SizedBox(height: 12),
            const _Field('Email address', Icons.email,
                type: TextInputType.emailAddress),
            const SizedBox(height: 12),
            const _Field('Create password', Icons.lock, obscure: true),
            const SizedBox(height: 12),
            const Text('Account privacy'),
            const SizedBox(height: 8),
            const _PrivacyChoice(),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => _info(
                context,
                'Account creation, OTP verification aur privacy save karne ke liye backend setup zaroori hai.',
              ),
              child: const Text('Create Account'),
            ),
          ],
        ),
      );
}

class _PrivacyChoice extends StatefulWidget {
  const _PrivacyChoice();

  @override
  State<_PrivacyChoice> createState() => _PrivacyChoiceState();
}

class _PrivacyChoiceState extends State<_PrivacyChoice> {
  bool isPrivate = false;

  @override
  Widget build(BuildContext context) => SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(isPrivate ? 'Private account' : 'Public account'),
        subtitle: Text(
          isPrivate
              ? 'Follow requests approve karne honge.'
              : 'Anyone can follow you.',
        ),
        value: isPrivate,
        onChanged: (v) => setState(() => isPrivate = v),
      );
}

class RecoveryScreen extends StatelessWidget {
  const RecoveryScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Account recovery')),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Recover your account',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Registered mobile number ya email enter karein. Verification flow backend connect hone ke baad kaam karega.',
            ),
            const SizedBox(height: 22),
            const _Field('Mobile number or email', Icons.verified_user),
            const SizedBox(height: 18),
            FilledButton(
              onPressed: () => _info(
                context,
                'OTP/email recovery abhi demo screen hai; backend integration pending hai.',
              ),
              child: const Text('Continue'),
            ),
          ],
        ),
      );
}

class _Field extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool obscure;
  final TextInputType type;

  const _Field(
    this.label,
    this.icon, {
    this.obscure = false,
    this.type = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) => TextField(
        obscureText: obscure,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
      );
}

void _info(BuildContext context, String message) => showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
