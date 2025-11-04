import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Welcome to CET Mobile Lab 2",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          // 🔴 TextButton (สีแดง)
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Colors.red, // กำหนดสีตัวอักษร
            ),
            onPressed: () {},
            child: const Text(
              "Click",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 10),

          // 🟢 FilledButton (พื้นเขียว)
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.green, // สีพื้นปุ่ม
            ),
            onPressed: () {},
            child: const Text(
              "Click",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 10),

          // 🟡 OutlinedButton (พื้นเหลืองอ่อน)
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.yellowAccent, // สีพื้น
              foregroundColor: Colors.black, // สีตัวอักษร
              side: const BorderSide(color: Colors.black, width: 2), // สีขอบ
            ),
            onPressed: () {},
            child: const Text(
              "Click",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 10),

          // 🔵 ElevatedButton (พื้นน้ำเงิน)
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue, // สีพื้น
              foregroundColor: Colors.white, // สีตัวอักษร
            ),
            onPressed: () {},
            child: const Text(
              "Click",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
