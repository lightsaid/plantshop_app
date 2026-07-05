import 'package:flutter/material.dart';
import 'package:plantshop_app/singleton_app/repository.dart';

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  final repo = RepositoryV3();

  @override
  void dispose() {
    super.dispose();
    RepositoryV3.destroy();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('计算器'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text(
                '采用单例模式结合ChangeNotifier实现一个简单状态管理，当退出此页面，会销毁单例实体，再次进来会重新构建。'),
            const SizedBox(height: 10),
            const Text('下面每个数字容器都是单独的Widget'),
            const SizedBox(height: 30),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ShowCounter01(),
                ShowCounter02(),
              ],
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ShowCounter03(),
                ShowCounter04(),
              ],
            ),
            const SizedBox(height: 40),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      repo.increment();
                      // NOTE: 本组件刷新,相关的 StatelessWidget 组件也会被更新
                      setState(() {});
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    child: const Text(
                      '增加',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () {
                      repo.decrement();
                      // 本组件刷新,相关的 StatelessWidget 组件也会被更新
                      setState(() {});
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    child: const Text(
                      '减少',
                      style: TextStyle(color: Colors.white),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: Text(
                '${repo.counter}',
                style: const TextStyle(
                  fontSize: 30,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ShowCounter01 extends StatefulWidget {
  const ShowCounter01({super.key});

  @override
  State<ShowCounter01> createState() => _ShowCounter01State();
}

class _ShowCounter01State extends State<ShowCounter01> {
  final repo = RepositoryV3();

  _listener() {
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    // NOTE: 添加监听，第一种监听方式
    repo.addListener(_listener);
  }

  @override
  void dispose() {
    super.dispose();
    // NOTE: 移除监听
    repo.removeListener(_listener);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.blue[400],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: Text('${repo.counter}'),
      ),
    );
  }
}

class ShowCounter02 extends StatefulWidget {
  const ShowCounter02({super.key});

  @override
  State<ShowCounter02> createState() => _State();
}

class _State extends State<ShowCounter02> {
  var repo = RepositoryV3();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.red[400],
        borderRadius: BorderRadius.circular(30),
      ),
      // NOTE: 第二种监听方式
      child: ListenableBuilder(
        listenable: repo,
        builder: (BuildContext context, Widget? child) {
          return Center(
            child: Text('${repo.counter}'),
          );
        },
      ),
    );
  }
}

class ShowCounter03 extends StatelessWidget {
  ShowCounter03({super.key});

  final repo = RepositoryV3();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.purple[400],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: Text('${repo.counter}'),
      ),
    );
  }
}

class ShowCounter04 extends StatelessWidget {
  ShowCounter04({super.key});

  final repo = RepositoryV3();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.green[400],
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: Text('${repo.counter}'),
      ),
    );
  }
}
