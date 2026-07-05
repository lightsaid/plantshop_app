import 'package:flutter/material.dart';
import 'package:plantshop_app/singleton_app/repository.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final TextEditingController userNameCtrl;
  late final TextEditingController passwordCtrl;

  var repo = Repository();

  @override
  initState() {
    userNameCtrl = TextEditingController();
    passwordCtrl = TextEditingController();
    super.initState();
  }

  Widget _inputFiled(String hint, TextEditingController controller,
      {bool isPassword = false}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.black26,
          width: 1.5,
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        onSubmitted: (value) {
          debugPrint("value:$value, ${controller.text}");
        },
        onChanged: (value) {
          debugPrint("value:$value, ${controller.text}");
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('登陆'),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                _inputFiled('用户名', userNameCtrl),
                const SizedBox(height: 16),
                _inputFiled('密码', passwordCtrl, isPassword: true),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () async {
                    debugPrint(
                        "username: ${userNameCtrl.text}, password: ${passwordCtrl.text}");
                    await repo.loginHandler(
                        userNameCtrl.text, passwordCtrl.text);
                    if (repo.isLoggedIn) {
                      Navigator.pushNamed(context, "/home");
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            '帐号或密码错误',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text('登陆'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
