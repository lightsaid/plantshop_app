// TODO: 尝试继承 ChangeNotifier 通知相关组件更新
// NOTE: 单例模式的数据，不会自动销毁，需要手动清理
import 'package:flutter/material.dart';

class Repository {
  /// 定义私有构造函数，默认就是返回Repository实例，不用写return语句
  /// 内部静态实例
  Repository._internal() {
    print("执行 Repository._internal() 初始化实例");
  }

  /// 定义一个静态实例
  static final Repository _instance = Repository._internal();

  /// 提供给外部使用
  static Repository get instance => _instance;

  /// 工厂构造函数, 外部支持var repo = Repository() 常规写法。
  factory Repository() => _instance;

  String _userName = '';
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;

  Future<void> loginHandler(String userName, String password) async {
    if (password == '123456') {
      _userName = userName;
      _isLoggedIn = true;
    }
  }

  logoutHandler() {
    _userName = '';
    _isLoggedIn = false;
  }

  sayHi() {
    print('Hi~');
  }

  /// 销毁数据方法，防止内存泄漏
  static void destroy() {
    // 销毁变量，需要一个一个变量去清理
  }
}

// NOTE: 第二版本
class RepositoryV2 {
  RepositoryV2._internal() {
    print("执行 Repository._internal() 初始化实例");
  }

  // 定义可为null的实例
  static RepositoryV2? _instance;

  static RepositoryV2 get instance {
    _instance ??= RepositoryV2._internal();
    return _instance!;
  }

  factory RepositoryV2() => instance;

  // NOTE: 销毁方法,这样就不会内存泄漏了
  // 特别适合某些模块功能的单体实例，退出模块时，直接清理，就不存内存泄漏了
  static void destroy() {
    _instance = null;
  }
}

class RepositoryV3 extends ChangeNotifier {
  RepositoryV3._internal() {
    print("执行 Repository._internal() 初始化实例");
  }

  // 定义可为null的实例
  static RepositoryV3? _instance;

  static RepositoryV3 get instance {
    _instance ??= RepositoryV3._internal();
    return _instance!;
  }

  factory RepositoryV3() => instance;

  int _counter = 0;
  int get counter => _counter;

  void increment() {
    _counter++;
    // 通知订阅者更新
    notifyListeners();
  }

  void decrement() {
    _counter--;
    // 通知订阅者更新
    notifyListeners();
  }

  // NOTE: 销毁方法,这样就不会内存泄漏了
  // 特别适合某些模块功能的单体实例，退出模块时，直接清理，就不存内存泄漏了
  static void destroy() {
    debugPrint("执行 RepositoryV3 destroy...");
    _instance = null;
  }
}
