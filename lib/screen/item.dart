import 'package:flutter/material.dart';
import '../models/foodmenu.dart';
import 'addform.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  final List<FoodMenu> emp = [
    FoodMenu(
        name: "สุกี้ผักรวม",
        component: "ไข่ไก่, ผักสด",
        price: 299,
        foodpic: Foodpic.menu1,
        foodType: FoodType.tom),
    FoodMenu(
        name: "สลัดผัก",
        component: "แครอท, มะเขือเทศ, ผักรวม",
        price: 159,
        foodpic: Foodpic.menu2,
        foodType: FoodType.others),
    FoodMenu(
        name: "สเต็กหมู",
        component: "สะโพกหมู, เรดโฮก, ผัก",
        price: 299,
        foodpic: Foodpic.menu3,
        foodType: FoodType.steak),
    FoodMenu(
        name: "สเต็กเนื้อ",
        component: "สันคอวัว, ไข่ดาว, เบคอน",
        price: 359,
        foodpic: Foodpic.menu4,
        foodType: FoodType.steak),
    FoodMenu(
        name: "แฮมเบอร์เกอร์",
        component: "",
        price: 159,
        foodpic: Foodpic.menu5,
        foodType: FoodType.fastfood),
  ];

  Color getBackgroundColor(FoodType type) {
  switch (type) {
    case FoodType.tom:
      return Colors.red.shade200;
    case FoodType.pad:
      return Colors.green.shade200;
    case FoodType.tod:
      return Colors.yellow.shade300;
    case FoodType.yum:
      return Colors.pink.shade200;
    case FoodType.steak:
      return Colors.brown.shade300;
    case FoodType.fastfood:
      return Colors.blue.shade200;
    case FoodType.others:
      return Colors.grey.shade400;
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("รายการอาหาร"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              await Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => AddForm(emp: emp)));
              setState(() {});
            },
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: emp.length,
              itemBuilder: (context, index) {
                final food = emp[index];
                return Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: getBackgroundColor(food.foodType),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: const [
                      BoxShadow(
                          color: Colors.black12, blurRadius: 4, offset: Offset(2, 2))
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(food.name,
                                style: const TextStyle(
                                    fontSize: 25, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 5),
                            Text("ประเภท: ${food.foodType.displayName}",
                                style: const TextStyle(fontSize: 15)),
                            const SizedBox(height: 5),
                            Text("ส่วนประกอบ: ${food.component}",
                                style: const TextStyle(fontSize: 15)),
                            const SizedBox(height: 5),
                            Text("ราคา: ${food.price} บาท",
                                style: const TextStyle(fontSize: 20)),
                          ]),
                      Image.asset(
                        food.foodpic.image,
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
