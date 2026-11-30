import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "MyApp",
      home: MyHomepage(),
    );
  }
}

class MyHomepage extends StatefulWidget {
  const new({super.key});

  @override
  State<MyHomepage> createState() => _MyHomepageState();
}

class _MyHomepageState extends State<MyHomepage> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hello World")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // จัดให้อยู่กึ่งกลางแนวตั้งด้วย
          children: [
            const Text(
              "How Many?",
              style: TextStyle(fontSize: 25, color: Colors.red),
            ),
            Text(
              count.toString(),
              style: const TextStyle(fontSize: 25, color: Colors.red),
            ),
            const Image( // กำหนดความสูงป้องกันรูปใหญ่จนล้นหน้าจอ
              image: NetworkImage(
                "https://i.pinimg.com/736x/e7/41/e5/e741e52b90e62d9cae945fbf646a7c8c.jpg",
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            count++;
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}