// 单例模式例子

// 写法1
class UserSession {
  /** 
   * NOTE:
   * 在dart中  UserSession._()、UserSession._internal()、UserSession._private()、UserSession._xxx()等
   * 其实都是dart语法中的私有命名构造函数，当定义了私有构造函数，dart就不会默认生成UserSession()构造函数了。
   * 
   * 比如常见的 ClassName.fromJson(json) 也是命名构造函数，从json数据构建一个实例
   */

  UserSession._();

  static final UserSession instance = UserSession._();

  showMessage() {
    print("Hello World");
  }
}

test() {
  // 因为 UserSession定义了，私有构造函数，这里会直接编译不通过，报红
  // UserSession();

  // 在同一个 Dart 文件里，它是可以访问 ._() 的；但是破坏了单例模式
  var s1 = UserSession._();
  s1.showMessage();

  // 如果是引入这个文件，只能这么访问
  UserSession.instance.showMessage();
}

// =====================================================

// 写法2 (更推荐)
class UserSession2 {
  static final UserSession2 _instance = UserSession2._();

  UserSession2._();

  factory UserSession2() {
    return _instance;
  }

  static UserSession2 get instance => _instance;

  void showMessage() {
    print("Hello World");
  }
}

test2() {
  // 那么在外部引入是，同时支持两种用法
  var s1 = UserSession2();
  s1.showMessage();

  UserSession2.instance.showMessage();
}

// TODO: 有空试试
// 一点想法，单例模式实现了数据共享，假如一个页面嵌套了很多层子组件，它们可以使用单例的数据，但是它们如何出发更新呢？
// 每个组件都有自己的setState函数，如果把setState函数存储到单例对象上，是不是就可以更新了呢？
