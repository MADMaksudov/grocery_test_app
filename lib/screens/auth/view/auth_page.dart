import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/styles/app_text_styles.dart';
import '../bloc/auth_bloc.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  static const routePath = '/auth';

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage>
    with SingleTickerProviderStateMixin {
  final _loginFormKey = GlobalKey<FormState>();
  final _signupFormKey = GlobalKey<FormState>();
  final _loginEmailController = TextEditingController();
  final _loginPasswordController = TextEditingController();
  final _signupNameController = TextEditingController();
  final _signupEmailController = TextEditingController();
  final _signupPasswordController = TextEditingController();

  late final AnimationController _animationController;
  bool _isLogin = true;
  bool _obscureLoginPassword = true;
  bool _obscureSignupPassword = true;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _loginEmailController.dispose();
    _loginPasswordController.dispose();
    _signupNameController.dispose();
    _signupEmailController.dispose();
    _signupPasswordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _toggle(bool isLogin) {
    if (_isLogin == isLogin) return;
    setState(() {
      _isLogin = isLogin;
      if (_isLogin) {
        _animationController.reverse();
      } else {
        _animationController.forward();
      }
    });
  }

  void _submit() {
    if (_isLogin) {
      if (!_loginFormKey.currentState!.validate()) return;
      context.read<AuthBloc>().add(
        LoginSubmitted(
          email: _loginEmailController.text.trim(),
          password: _loginPasswordController.text,
        ),
      );
      return;
    }
    if (!_signupFormKey.currentState!.validate()) return;
    context.read<AuthBloc>().add(
      SignUpSubmitted(
        username: _signupNameController.text.trim(),
        email: _signupEmailController.text.trim(),
        password: _signupPasswordController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.failure && state.message.isNotEmpty) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.message)));
        }
        if (state.status == AuthStatus.success) {
          if (_isLogin && !_hasNavigated) {
            _hasNavigated = true;
            // ScaffoldMessenger.of(context)
            //   ..hideCurrentSnackBar()
            //   ..showSnackBar(SnackBar(content: Text(state.message)));
            // Use SchedulerBinding to ensure navigation happens after frame
            if (mounted) {
              try {
                context.go('/home');
              } catch (e) {
                try {
                  GoRouter.of(context).go('home');
                } catch (e2) {}
              }
            }
          } else if (!_isLogin) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.message)));
            _toggle(true);
          }
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFF7F1F1),
                  Color(0xFFF4F8F4),
                  Color(0xFFF8F3F9),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  child: Column(
                    children: [
                      const _Logo(),
                      const SizedBox(height: 24),
                      _buildSwitcher(),
                      const SizedBox(height: 8),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeInOut,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: const [
                            BoxShadow(
                              offset: Offset(0, 14),
                              blurRadius: 40,
                              color: Color(0x1A000000),
                            ),
                          ],
                        ),
                        child: AnimatedSize(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 400),
                            switchInCurve: Curves.easeOutBack,
                            switchOutCurve: Curves.easeInBack,
                            transitionBuilder: (child, animation) {
                              final offsetAnimation = Tween<Offset>(
                                begin: Offset(_isLogin ? 0.1 : -0.1, 0),
                                end: Offset.zero,
                              ).animate(animation);
                              return FadeTransition(
                                opacity: animation,
                                child: SlideTransition(
                                  position: offsetAnimation,
                                  child: child,
                                ),
                              );
                            },
                            child: _isLogin
                                ? _LoginForm(
                                    key: const ValueKey('login_form'),
                                    formKey: _loginFormKey,
                                    emailController: _loginEmailController,
                                    passwordController:
                                        _loginPasswordController,
                                    obscurePassword: _obscureLoginPassword,
                                    onTogglePassword: () {
                                      setState(() {
                                        _obscureLoginPassword =
                                            !_obscureLoginPassword;
                                      });
                                    },
                                  )
                                : _SignUpForm(
                                    key: const ValueKey('signup_form'),
                                    formKey: _signupFormKey,
                                    nameController: _signupNameController,
                                    emailController: _signupEmailController,
                                    passwordController:
                                        _signupPasswordController,
                                    obscurePassword: _obscureSignupPassword,
                                    onTogglePassword: () {
                                      setState(() {
                                        _obscureSignupPassword =
                                            !_obscureSignupPassword;
                                      });
                                    },
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF4CAF6D),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                          ),
                          onPressed: state.status == AuthStatus.loading
                              ? null
                              : _submit,
                          child: state.status == AuthStatus.loading
                              ? const SizedBox(
                                  width: 26,
                                  height: 26,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.4,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : Text(_isLogin ? 'Log In' : 'Sign Up'),
                        ),
                      ),
                      const SizedBox(height: 18),
                      GestureDetector(
                        onTap: () => _toggle(!_isLogin),
                        child: RichText(
                          text: TextSpan(
                            style: AppTextStyles.bodyMediumSecondary.copyWith(
                              color: Colors.black,
                            ),
                            children: [
                              TextSpan(
                                text: _isLogin
                                    ? "Don't have an account? "
                                    : 'Already have an account? ',
                              ),
                              TextSpan(
                                text: _isLogin ? 'Sign up' : 'Log in',
                                style: AppTextStyles.linkPrimary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSwitcher() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0x99FFFFFF),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          AnimatedAlign(
            alignment: _isLogin ? Alignment.centerLeft : Alignment.centerRight,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            child: FractionallySizedBox(
              widthFactor: .48,
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x26000000),
                      blurRadius: 12,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: _SwitcherButton(
                  label: 'Log In',
                  isActive: _isLogin,
                  onTap: () => _toggle(true),
                ),
              ),
              Expanded(
                child: _SwitcherButton(
                  label: 'Sign Up',
                  isActive: !_isLogin,
                  onTap: () => _toggle(false),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SwitcherButton extends StatelessWidget {
  const _SwitcherButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedDefaultTextStyle(
        duration: const Duration(milliseconds: 250),
        style: AppTextStyles.switcherButton(isActive: isActive),
        child: Center(child: Text(label)),
      ),
    );
  }
}

class _LoginForm extends StatelessWidget {
  const _LoginForm({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.obscurePassword,
    required this.onTogglePassword,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool obscurePassword;
  final VoidCallback onTogglePassword;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Welcome Back', style: AppTextStyles.headlineSmallSemiBold),
          const SizedBox(height: 6),
          Text(
            'Enter your email and password',
            style: AppTextStyles.bodyMediumSecondary,
          ),
          const SizedBox(height: 24),
          Text('Email', style: AppTextStyles.labelLarge),
          const SizedBox(height: 8),
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Введите email';
              }
              if (!value.contains('@')) {
                return 'Некорректный email';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          Text('Password', style: AppTextStyles.labelLarge),
          const SizedBox(height: 8),
          TextFormField(
            controller: passwordController,
            obscureText: obscurePassword,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Введите пароль';
              }
              if (value.length < 6) {
                return 'Минимум 6 символов';
              }
              return null;
            },
            decoration: InputDecoration(
              suffixIcon: IconButton(
                onPressed: onTogglePassword,
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text('Forgot Password?'),
            ),
          ),
        ],
      ),
    );
  }
}

class _SignUpForm extends StatelessWidget {
  const _SignUpForm({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.obscurePassword,
    required this.onTogglePassword,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool obscurePassword;
  final VoidCallback onTogglePassword;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Create Account', style: AppTextStyles.headlineSmallSemiBold),
          const SizedBox(height: 6),
          Text(
            'Enter your credentials to continue',
            style: AppTextStyles.bodyMediumSecondary,
          ),
          const SizedBox(height: 24),
          Text('Username', style: AppTextStyles.labelLarge),
          const SizedBox(height: 8),
          TextFormField(
            controller: nameController,
            textCapitalization: TextCapitalization.words,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Введите имя';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          Text('Email', style: AppTextStyles.labelLarge),
          const SizedBox(height: 8),
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Введите email';
              }
              if (!value.contains('@')) {
                return 'Некорректный email';
              }
              return null;
            },
            decoration: const InputDecoration(
              suffixIcon: Icon(Icons.check_circle, color: Color(0xFF4CAF6D)),
            ),
          ),
          const SizedBox(height: 20),
          Text('Password', style: AppTextStyles.labelLarge),
          const SizedBox(height: 8),
          TextFormField(
            controller: passwordController,
            obscureText: obscurePassword,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Введите пароль';
              }
              if (value.length < 6) {
                return 'Минимум 6 символов';
              }
              return null;
            },
            decoration: InputDecoration(
              suffixIcon: IconButton(
                onPressed: onTogglePassword,
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text.rich(
            TextSpan(
              style: AppTextStyles.bodySmall,
              children: const [
                TextSpan(text: 'By continuing you agree to our '),
                TextSpan(
                  text: 'Terms of Service ',
                  style: AppTextStyles.linkPrimary,
                ),
                TextSpan(text: 'and '),
                TextSpan(
                  text: 'Privacy Policy.',
                  style: AppTextStyles.linkPrimary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 800),
      curve: Curves.elasticOut,
      tween: Tween(begin: 0, end: 1),
      builder: (context, value, child) {
        return Transform.scale(scale: max(value, .2), child: child);
      },
      child: Container(
        width: 70,
        height: 70,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFFFFF2E9),
        ),
        child: const Icon(
          Icons.local_florist,
          color: Color(0xFFE76F51),
          size: 34,
        ),
      ),
    );
  }
}
