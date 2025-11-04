import 'package:flutter/material.dart';
import '../models/foodmenu.dart';

class AddForm extends StatefulWidget {
  final List<FoodMenu> emp;
  const AddForm({super.key, required this.emp});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  String _component = '';
  int _price = 0;
  FoodType _foodType = FoodType.others;
  Foodpic _foodpic = Foodpic.menu1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มรายการอาหาร"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // ชื่ออาหาร
              TextFormField(
                maxLength: 20,
                decoration: const InputDecoration(
                    labelText: "ชื่ออาหาร", labelStyle: TextStyle(fontSize: 20)),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "กรุณากรอกชื่ออาหาร";
                  }
                  return null;
                },
                onSaved: (value) {
                  _name = value!;
                },
              ),
              const SizedBox(height: 10),

              // ส่วนประกอบ
              TextFormField(
                maxLength: 100,
                decoration: const InputDecoration(
                    labelText: "ส่วนประกอบ", labelStyle: TextStyle(fontSize: 20)),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "กรุณากรอกส่วนประกอบ";
                  }
                  return null;
                },
                onSaved: (value) {
                  _component = value!;
                },
              ),
              const SizedBox(height: 10),

              // ราคา
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: "ราคา", labelStyle: TextStyle(fontSize: 20)),
                validator: (value) {
                  if (value == null || value.isEmpty) return "กรุณากรอกราคา";
                  if (int.tryParse(value) == null) return "กรุณากรอกตัวเลข";
                  return null;
                },
                onSaved: (value) {
                  _price = int.parse(value!);
                },
              ),
              const SizedBox(height: 10),

              // Dropdown ชนิดอาหาร
              DropdownButtonFormField<FoodType>(
                value: _foodType,
                decoration: const InputDecoration(
                    labelText: "ประเภทอาหาร", labelStyle: TextStyle(fontSize: 20)),
                items: FoodType.values
                    .map((type) => DropdownMenuItem(
                          value: type,
                          child: Text(type.displayName),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _foodType = value!;
                  });
                },
              ),
              const SizedBox(height: 10),

              // Dropdown เลือกรูปภาพ
              DropdownButtonFormField<Foodpic>(
                value: _foodpic,
                decoration: const InputDecoration(
                    labelText: "เลือกรูปอาหาร", labelStyle: TextStyle(fontSize: 20)),
                items: Foodpic.values
                    .map((pic) => DropdownMenuItem(
                          value: pic,
                          child: Row(
                            children: [
                              Image.asset(pic.image, width: 40, height: 40),
                              const SizedBox(width: 10),
                              Text(pic.namefood),
                            ],
                          ),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _foodpic = value!;
                  });
                },
              ),
              const SizedBox(height: 20),

              // ปุ่มบันทึก
              FilledButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();

                    // เพิ่มข้อมูลลง List จากหน้า Item
                    widget.emp.add(FoodMenu(
                      name: _name,
                      component: _component,
                      price: _price,
                      foodpic: _foodpic,
                      foodType: _foodType,
                    ));

                    Navigator.pop(context);
                  }
                },
                style: FilledButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text(
                  "บันทึก",
                  style: TextStyle(fontSize: 20),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
