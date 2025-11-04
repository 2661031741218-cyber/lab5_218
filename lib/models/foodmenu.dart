enum FoodType { tom, pad, tod, yum, steak, fastfood, others }

extension FoodTypeExtension on FoodType {
  String get displayName {
    switch (this) {
      case FoodType.tom:
        return "ต้ม";
      case FoodType.pad:
        return "ผัด";
      case FoodType.tod:
        return "ทอด";
      case FoodType.yum:
        return "ยำ";
      case FoodType.steak:
        return "สเต็ก";
      case FoodType.fastfood:
        return "ฟาสต์ฟู้ด";
      case FoodType.others:
        return "อื่นๆ";
    }
  }
}

enum Foodpic {
  menu1(namefood: "Suki", image: "assets/images/1.png"),
  menu2(namefood: "Mixed salad", image: "assets/images/2.png"),
  menu3(namefood: "Pork Steak", image: "assets/images/3.png"),
  menu4(namefood: "Beef Steak", image: "assets/images/4.png"),
  menu5(namefood: "Hamburger", image: "assets/images/5.png"),
  menu6(namefood: "Pizza", image: "assets/images/6.png");

  const Foodpic({required this.image, required this.namefood});
  final String image;
  final String namefood;
}

class FoodMenu {
  FoodMenu({
    required this.name,
    required this.component,
    required this.price,
    required this.foodpic,
    required this.foodType,
  });

  String name;
  String component;
  int price;
  Foodpic foodpic;
  FoodType foodType;

  // สำหรับ compatibility
  String get type => foodType.displayName;
}
