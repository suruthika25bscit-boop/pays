import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController(text: 'suruthika@paysafe.app');
  final _phoneController = TextEditingController();
  final _upiController = TextEditingController();
  final _passwordController = TextEditingController(text: 'PaySafe@123');
  final _confirmController = TextEditingController();

  bool _isRegister = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _acceptTerms = false;
  String? _errorBanner;
  int _strength = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _upiController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _switchMode(bool register) {
    setState(() {
      _isRegister = register;
      _errorBanner = null;
      _formKey.currentState?.reset();
      if (register) {
        _emailController.clear();
        _passwordController.clear();
        _strength = 0;
      } else {
        _emailController.text = 'suruthika@paysafe.app';
        _passwordController.text = 'PaySafe@123';
      }
    });
  }

  void _submit(AppState state) {
    FocusScope.of(context).unfocus();
    setState(() => _errorBanner = null);

    if (!_formKey.currentState!.validate()) return;

    if (_isRegister) {
      if (!_acceptTerms) {
        setState(() => _errorBanner = 'Please accept the PaySafe Safety & Privacy Terms.');
        return;
      }
      final res = state.registerUser(
        name: _nameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        upiId: _upiController.text,
        password: _passwordController.text,
      );
      if (!res.success) {
        setState(() => _errorBanner = res.message);
      }
    } else {
      final res = state.loginUser(
        email: _emailController.text,
        password: _passwordController.text,
      );
      if (!res.success) {
        setState(() => _errorBanner = res.message);
      }
    }
  }

  void _showForgotPassword(BuildContext context, AppState state) {
    final resetEmail = TextEditingController(text: _emailController.text.trim());
    final resetKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(20, 4, 20, MediaQuery.of(ctx).viewInsets.bottom + 24),
        child: Form(
          key: resetKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Reset Password', style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              const Text('Enter your registered email to receive secure reset instructions.'),
              const SizedBox(height: 16),
              TextFormField(
                controller: resetEmail,
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  prefixIcon: Icon(Icons.mail_outline_rounded),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  if (!resetKey.currentState!.validate()) return;
                  final res = state.authService.requestPasswordReset(resetEmail.text);
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res.message)));
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Text('Send Reset Link'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final strengthLabels = ['Weak', 'Weak', 'Fair', 'Good', 'Strong'];
    final strengthColors = [
      AppColors.danger,
      AppColors.danger,
      AppColors.warning,
      AppColors.primaryLight,
      AppColors.accent,
    ];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppColors.primary, AppColors.accent],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(Icons.shield_rounded, color: Colors.white, size: 30),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      _isRegister ? 'Create PaySafe Account' : 'Welcome to PaySafe',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.4,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _isRegister
                          ? 'Register securely to protect your UPI payments.'
                          : 'Sign in with salted SHA-256 protected credentials.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.75),
                          ),
                    ),
                    const SizedBox(height: 20),
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(value: false, label: Text('Sign In'), icon: Icon(Icons.login_rounded)),
                        ButtonSegment(value: true, label: Text('Register'), icon: Icon(Icons.person_add_alt_1_rounded)),
                      ],
                      selected: {_isRegister},
                      onSelectionChanged: (s) => _switchMode(s.first),
                    ),
                    const SizedBox(height: 20),
                    if (_errorBanner != null) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.danger.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.danger.withOpacity(0.35)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.error_outline_rounded, color: AppColors.danger, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _errorBanner!,
                                style: const TextStyle(color: AppColors.danger, fontSize: 12.5, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],
                    if (_isRegister) ...[
                      TextFormField(
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        validator: Validators.name,
                        decoration: const InputDecoration(
                          labelText: 'Full Name',
                          prefixIcon: Icon(Icons.person_outline_rounded),
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: Validators.email,
                      decoration: const InputDecoration(
                        labelText: 'Email Address',
                        prefixIcon: Icon(Icons.mail_outline_rounded),
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (_isRegister) ...[
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        validator: Validators.phone,
                        decoration: const InputDecoration(
                          labelText: 'Mobile Number (10 digits)',
                          prefixIcon: Icon(Icons.phone_android_rounded),
                          counterText: '',
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _upiController,
                        validator: Validators.upiId,
                        decoration: const InputDecoration(
                          labelText: 'UPI ID (e.g. name@paysafe)',
                          prefixIcon: Icon(Icons.alternate_email_rounded),
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      validator: _isRegister ? Validators.strongPassword : Validators.loginPassword,
                      onChanged: (v) {
                        if (_isRegister) {
                          setState(() => _strength = Validators.passwordStrength(v));
                        }
                      },
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          icon: Icon(_obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                        ),
                      ),
                    ),
                    if (_isRegister) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: _strength / 4,
                                minHeight: 6,
                                color: strengthColors[_strength],
                                backgroundColor: Colors.grey.withOpacity(0.2),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            strengthLabels[_strength],
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: strengthColors[_strength],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _confirmController,
                        obscureText: _obscureConfirm,
                        validator: (v) => v != _passwordController.text ? 'Passwords do not match' : null,
                        decoration: InputDecoration(
                          labelText: 'Confirm Password',
                          prefixIcon: const Icon(Icons.lock_reset_rounded),
                          suffixIcon: IconButton(
                            icon: Icon(_obscureConfirm ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                            onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      CheckboxListTile(
                        value: _acceptTerms,
                        onChanged: (v) => setState(() => _acceptTerms = v ?? false),
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: const Text(
                          'I agree to PaySafe Security & Privacy terms.',
                          style: TextStyle(fontSize: 12.5),
                        ),
                      ),
                    ] else ...[
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () => _showForgotPassword(context, appState),
                          child: const Text('Forgot password?'),
                        ),
                      ),
                    ],
                    const SizedBox(height: 10),
                    FilledButton(
                      onPressed: () => _submit(appState),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: Text(
                        _isRegister ? 'Create Account' : 'Sign In',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                    if (!_isRegister) ...[
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: appState.signIn,
                        icon: const Icon(Icons.fingerprint_rounded),
                        label: const Text('Continue with Biometrics'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ],
                    const SizedBox(height: 22),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.verified_user_outlined, size: 16, color: AppColors.accent),
                        const SizedBox(width: 6),
                        Text(
                          'Salted SHA-256 auth • Lockout protection',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
