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
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'MENU-6806022510149'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<foodMenu> menu = [
    foodMenu("กุ้งเผา", "500"),
    foodMenu("กระเพราหมู", "80"),
    foodMenu("กุ้งเผา", "35"),
    foodMenu("กระเพราหมู", "80"),
    foodMenu("กุ้งเผา", "500"),
    foodMenu("กระเพราหมู", "80"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text("เลือกเมนูอาหาร"),
      ),
      body: ListView.builder(
        itemCount: menu.length,
        itemBuilder: (BuildContext context, int index) {
          foodMenu food = menu[index];
          return ListTile(
            leading: Icon(
              Icons.fastfood, // เปลี่ยนจาก icon เป็น Icons.ชื่อไอคอน
              size: 40,
              color: const Color.fromARGB(255, 0, 0, 0),
            ),
            title: Text("เมนูที่ ${index + 1}"),
            subtitle: Text(food.name + " ราคา " + food.price + " บาท"),
          );
        },
      ),
    );
  }

  List<Widget> getdata(int countList) {
    List<Widget> data = [];
    data.add(
      const Text(
        'กดปุ่ม จำนวนกี่ครั้งแล้ว',
        style: TextStyle(fontSize: 30, color: Colors.red),
      ),
    );
    for (var i = 1; i <= countList; i++) {
      var menu = ListTile(
        title: Text(
          "เมนูที่ $i",
          style: TextStyle(fontSize: 20, color: Colors.blue),
        ),
        subtitle: Text("หัวข้อย่อย $i"),
      );
      data.add(menu);
    }
    return data;
  }
}
