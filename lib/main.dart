
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: const Color(0xFFFFF5F8),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.pinkAccent,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const MenuPage(),
    );
  }
}

// หน้าเมนู (เริ่มต้นที่หน้านี้)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู')),
      body: Column(children: [
        Row(
          children: [
            SizedBox(
              width: 10,
              height: 80,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Calculate1Page(),
                  ),
                );
              },
              child: Text('คำนวณพื้นที่สี่เหลี่ยม'),
            ),
          ],
        ),

        Row(
          children: [
            SizedBox(
              height: 40,
              width: 10,
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Calculate2Page(),
                  ),
                );
              },
              child: Text('คำนวณเส้นรอบรูปขนมเปียกปูน'),
            ),
          ],
        ),
      ]),
    );
  }
}

// หน้าคํานวณ 1
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  //พื้นที่ = กว้าง * ยาว
  //output = input1 * input2

  //ประกาศตัวแปร
  final widthController = TextEditingController();
  final lengthController = TextEditingController();

  double area = 0;
  double w = 0;
  double l = 0;

  void calculate() {
    w = double.tryParse(widthController.text) ?? 0;
    l = double.tryParse(lengthController.text) ?? 0;

    setState(() {
      //ใส่สูตร แทนค่าตัวแปร
      area = w * l;
    });
  }

  //สร้างหน้าจอ
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คํานวณพื้นที่สี่เหลี่ยม')),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Text(
              'กว้าง ${w} เมตร ยาว ${l} เมตร',
              style: const TextStyle(
                color: Colors.pink,
                fontSize: 16,
              ),
            ),
            Text(
              'พื้นที่สี่เหลี่ยม เท่ากับ ${area} ตารางเมตร',
              style: const TextStyle(
                color: Colors.pink,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: widthController,
              decoration: InputDecoration(
                label: Text('กว้าง (เมตร)'),
                icon: Icon(Icons.looks_one),
                iconColor: Colors.pinkAccent,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: lengthController,
              decoration: InputDecoration(
                label: Text('ยาว (เมตร)'),
                icon: Icon(Icons.looks_two),
                iconColor: Colors.pinkAccent,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: calculate,
              child: Text('คำนวณ'),
            )
          ],
        ),
      ),
    );
  }
}

// หน้าคํานวณ 2
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});

  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {
  //พื้นที่ = 4 * ความยาวด้าน
  //output = input1 * input2

  //ประกาศตัวแปร
  final widthController = TextEditingController();
  final lengthController = TextEditingController();

  double area = 0;
  double w = 4;
  double l = 0;

  void calculate() {
    w = double.tryParse(widthController.text) ?? 4;
    l = double.tryParse(lengthController.text) ?? 0;

    setState(() {
      //ใส่สูตร แทนค่าตัวแปร
      area = w * l;
    });
  }

  //สร้างหน้าจอ
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณเส้นรอบรูปขนมเปียกปูน')),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Text(
              'กว้าง 4 เมตร ยาว ${l} เมตร',
              style: const TextStyle(
                color: Colors.pink,
                fontSize: 16,
              ),
            ),
            Text(
              'พื้นที่สี่เหลี่ยม เท่ากับ ${area} ตารางเมตร',
              style: const TextStyle(
                color: Colors.pink,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: lengthController,
              decoration: InputDecoration(
                label: Text('ยาว (เมตร)'),
                icon: Transform.translate(
                  offset: const Offset(10, 0.0),
                  child: Transform.rotate(
                    angle: 0.785398,
                    child: Icon(
                      Icons.crop_square,
                      color: Colors.pinkAccent,
                    ),
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: calculate,
              child: Text('คำนวณ'),
            )
          ],
        ),
      ),
    );
  }
}
