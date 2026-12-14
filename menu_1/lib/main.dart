import 'package:material_ui/material_ui.dart';

import 'foodMenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Foodmenu> menu = [
    Foodmenu("กุ้งเผา", "500"),
    Foodmenu("กระเพราหมู", "80"),
    Foodmenu("ส้มตำ", "80"),
  ];
  int number = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      number++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // List<Widget> data = getdata(number);

    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: ListView.builder(
        itemCount: menu.length,
        itemBuilder: (BuildContext context, int index) {
          Foodmenu food = menu[index];
          return ListTile(
            leading: Icon(Icons.add_shopping_cart_sharp),
            title: Text("เมนูที่ ${index + 1}"),
            subtitle: Text(
              food.name + "ราคา" + food.price,
              style: TextStyle(fontSize: 20, color: Colors.redAccent),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  List<Widget> getdata(int countList) {
    List<Widget> data = [];
    data.add(
      const Text(
        "List กดปุ่มจำนวนกี่ครั้งเเล้ว",
        style: TextStyle(fontSize: 40),
        selectionColor: Colors.blue,
      ),
    );
    data.add(
      Text(
        '$number',
        style: TextStyle(fontSize: 40),
        selectionColor: Colors.deepOrange,
      ),
    );
    data.add(Text("เพิ่มข้อมูล 1"));
    data.add(Text("เพิ่มข้อมูล 2"));
    for (int i = 1; i <= number; i++) {
      var menu = ListTile(
        title: Text(
          "เมนูที่ + $i",
          style: TextStyle(fontSize: 20, color: Colors.deepPurple),
        ),
        subtitle: Text(
          "หัวข้อย่อยที่ $i",
          style: TextStyle(fontSize: 20, color: Colors.pink),
        ),
      );
      data.add(
        Text(
          "เพิ่มข้อมูล จาก for รอบที่ + $i",
          style: TextStyle(fontSize: 20, color: Colors.deepPurple),
        ),
      );
      data.add(menu);
    }
    return data;
  }
}
