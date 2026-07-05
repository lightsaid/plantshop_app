import 'package:flutter/material.dart';
import 'package:plantshop_app/singleton_app/repository.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var repo = Repository();

  @override
  void initState() {
    super.initState();
    Repository.instance.sayHi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('首页'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            child: UserCard(),
          ),
          const SizedBox(height: 40),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!repo.isLoggedIn)
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, "/login");
                    },
                    child: Text(
                      '去登陆',
                      style: TextStyle(
                        color: Colors.blue[400],
                      ),
                    ),
                  ),
                if (repo.isLoggedIn)
                  TextButton(
                    onPressed: () {
                      // 退出登陆
                      repo.logoutHandler();
                      // 更新状态
                      setState(() {});
                    },
                    child: Text(
                      '退出',
                      style: TextStyle(
                        color: Colors.red[400],
                      ),
                    ),
                  ),
                if (repo.isLoggedIn)
                  LogoutBtn(
                    refresh: () {
                      // 这里要执行刷新，才能感知退出
                      setState(() {});
                    },
                  ),
              ],
            ),
          ),
          ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, "/counter");
              },
              child: const Text('计数器'))
        ],
      ),
    );
  }
}

class UserCard extends StatelessWidget {
  const UserCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          child: Text('用户名称：${Repository.instance.userName}'),
        ),
      ],
    );
  }
}

class LogoutBtn extends StatelessWidget {
  final Function refresh;
  const LogoutBtn({super.key, required this.refresh});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: () {
          Repository.instance.logoutHandler();
          refresh();
        },
        child: const Text("退出操作2"));
  }
}
