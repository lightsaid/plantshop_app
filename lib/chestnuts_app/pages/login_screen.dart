import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;
  bool _isPasswordVisible = false;

  // color
  final Color _primaryColor = const Color(0xFF4F46E5);
  final Color _darkTextColor = const Color(0xFF0F172A);
  final Color _bodyTextColor = const Color(0xFF475569);
  final Color _borderColor = const Color(0xFFE2E8F0);
  final Color _bgLightColor = const Color(0xFFF8FAFC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // NOTE: 不需要AppBar，因为AppBar从顶上布局包含安全区域
      // appBar: AppBar(
      //   title: const Text('登陆页'),
      // ),
      backgroundColor: _bgLightColor,
      body: Stack(
        children: [
          _Backgrounddecoration(color: _primaryColor),
          // NOTE: 因为上面没用AppBar，因此需要使用SafeArea
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      children: [
                        _LoginHeader(
                          bodyColor: _bodyTextColor,
                          darkColor: _darkTextColor,
                        ),
                        const SizedBox(height: 48),
                        _LoginFormFields(
                          primaryColor: _primaryColor,
                          bodyColor: _bodyTextColor,
                          darkColor: _darkTextColor,
                          borderColor: _borderColor,
                          isPasswordVisible: _isPasswordVisible,
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 背景上面两个大小圈圈
class _Backgrounddecoration extends StatelessWidget {
  final Color color;
  const _Backgrounddecoration({
    // super.key,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -60,
          left: -60,
          child: _blob(280, color.withOpacity(0.08)),
        ),
        Positioned(
          bottom: -80,
          right: -60,
          child: _blob(230, color.withOpacity(0.12)),
        ),
      ],
    );
  }

  Widget _blob(double size, Color color) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      );
}

class _LoginHeader extends StatelessWidget {
  final Color bodyColor;
  final Color darkColor;

  const _LoginHeader({required this.darkColor, required this.bodyColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 70),
        Text(
          'Welcome back',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: darkColor,
            letterSpacing: -0.5,
          ),
        ),
        Text(
          'Enter you credentials to access your account',
          style: TextStyle(
            fontSize: 16,
            color: bodyColor,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _LoginFormFields extends StatelessWidget {
  final Color primaryColor, darkColor, bodyColor, borderColor;
  final bool isPasswordVisible;
  const _LoginFormFields({
    required this.primaryColor,
    required this.darkColor,
    required this.bodyColor,
    required this.borderColor,
    required this.isPasswordVisible,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label("Email address"),
        _inputFiled(Icons.mail_lock_rounded, 'Enter your email'),
        const SizedBox(height: 24),
        _label("Password"),
        _inputFiled(
          Icons.lock_open_rounded,
          'Enter your password',
          suffix: IconButton(
            onPressed: () {},
            icon: Icon(
              isPasswordVisible
                  ? Icons.visibility_rounded
                  : Icons.visibility_off_rounded,
              size: 20,
              color: bodyColor,
            ),
          ),
        ),
        const SizedBox(height: 30),
        _LoginButton(btnColor: darkColor),
        const SizedBox(height: 20),
        _SocialLoginSection(
          bodyColor: bodyColor,
          darkColor: darkColor,
          borderColor: borderColor,
        ),
        const SizedBox(height: 10),
        _FooterSection(primaryColor: primaryColor, bodyColor: bodyColor),
      ],
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: bodyColor.withOpacity(0.8),
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _inputFiled(
    IconData icon,
    String hit, {
    bool isPassword = false,
    Widget? suffix,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: darkColor.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: TextField(
        obscureText: isPassword && !isPasswordVisible,
        style: TextStyle(
          color: darkColor,
          fontWeight: FontWeight.bold,
        ),
        decoration: InputDecoration(
          hintText: hit,
          hintStyle: TextStyle(
            color: bodyColor.withOpacity(0.4),
            fontSize: 15,
          ),
          prefixIcon: Icon(icon, color: primaryColor, size: 22),
          suffix: suffix,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}

class _LoginButton extends StatelessWidget {
  final Color btnColor;
  const _LoginButton({required this.btnColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: btnColor,
          foregroundColor: Colors.white, // 影响按钮文字,如果下面Text不给color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: const Text(
          'Sign In',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _SocialLoginSection extends StatelessWidget {
  final Color bodyColor, darkColor, borderColor;
  const _SocialLoginSection({
    required this.bodyColor,
    required this.darkColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            'Or continue with',
            style: TextStyle(
              color: bodyColor.withOpacity(0.7),
              fontSize: 24,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            _tile('Google', null, icon: Icons.android),
            const SizedBox(width: 20),
            _tile('Apple', null, icon: Icons.apple),
          ],
        ),
      ],
    );
  }

  Widget _tile(String label, String? imageUrl, {IconData? icon}) {
    return Expanded(
      child: Container(
        height: 58,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (imageUrl != null)
              Image.network(imageUrl, height: 18)
            else
              Icon(icon, size: 22, color: darkColor),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: darkColor,
                fontSize: 15,
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _FooterSection extends StatelessWidget {
  final Color primaryColor, bodyColor;
  const _FooterSection({required this.primaryColor, required this.bodyColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'New here?',
          style: TextStyle(color: bodyColor),
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            'Create an Account',
            style: TextStyle(color: primaryColor, fontWeight: FontWeight.w800),
          ),
        )
      ],
    );
  }
}
