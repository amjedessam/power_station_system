// class Dish {
//   int? id;
//   String image;
//   String title;
//   String description;
//   String price;
//   String category;

//   Dish({
//     this.id,
//     required this.image,
//     required this.title,
//     required this.description,
//     required this.price,
//     required this.category,
//   });

//   // تحويل كائن Dish إلى Map لتخزينه في قاعدة البيانات
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'image': image,
//       'title': title,
//       'description': description,
//       'price': price,
//       'category': category,
//     };
//   }

//   // إنشاء كائن Dish من Map تم جلبه من قاعدة البيانات
//   factory Dish.fromMap(Map<String, dynamic> map) {
//     return Dish(
//       id: map['id'],
//       image: map['image'],
//       title: map['title'],
//       description: map['description'],
//       price: map['price'],
//       category: map['category'],
//     );
//   }
// }
// class DishModel {
//   final int? id;
//   final String name;
//   final String image;
//   final double price;
//   final String category;

//   DishModel({
//     this.id,
//     required this.name,
//     required this.image,
//     required this.price,
//     required this.category,
//   });

//   // لتحويل البيانات من Supabase إلى كائن DishModel
//   factory DishModel.fromSupabase(Map<String, dynamic> map, String category) {
//     return DishModel(
//       id: map['id'],
//       name: map['Name'] ?? '',
//       image: map['Image'] ?? '',
//       price: (map['Price'] ?? 0).toDouble(),
//       category: category,
//     );
//   }

//   // لتحويل كائن DishModel إلى Map للتخزين في SQLite
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'name': name,
//       'image': image,
//       'price': price,
//       'category': category,
//     };
//   }

//   // لتحويل Map من SQLite إلى كائن DishModel
//   factory DishModel.fromMap(Map<String, dynamic> map) {
//     return DishModel(
//       id: map['id'],
//       name: map['name'],
//       image: map['image'],
//       price: (map['price'] ?? 0).toDouble(),
//       category: map['category'] ?? '',
//     );
//   }
// }
