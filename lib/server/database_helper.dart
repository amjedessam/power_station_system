// import 'package:sqflite/sqflite.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:path/path.dart';
// import 'package:path_provider/path_provider.dart';
// import 'dart:io';
// import 'dart:async';
// import 'package:connectivity_plus/connectivity_plus.dart';

// import 'dish_model.dart'; // استيراد نموذج الطبق

// class DatabaseHelper {
//   static const _databaseName = "food_database.db";
//   static const _databaseVersion = 1;
//   static const table = 'dishes';

//   // اجعلها فئة singleton
//   DatabaseHelper._privateConstructor();
//   static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

//   static Database? _database;
//   Future<Database?> get database async {
//     if (_database != null) return _database;
//     _database = await _initDatabase();
//     return _database;
//   }

//   // فتح أو إنشاء قاعدة البيانات
//   _initDatabase() async {
//     Directory documentsDirectory = await getApplicationDocumentsDirectory();
//     String path = join(documentsDirectory.path, _databaseName);
//     return await openDatabase(
//       path,
//       version: _databaseVersion,
//       onCreate: _onCreate,
//     );
//   }

//   // الكود SQL لإنشاء الجدول
//   Future _onCreate(Database db, int version) async {
//     await db.execute('''
//       CREATE TABLE $table (
//         id INTEGER PRIMARY KEY AUTOINCREMENT,
//         image TEXT NOT NULL,
//         title TEXT NOT NULL,
//         description TEXT NOT NULL,
//         price TEXT NOT NULL,
//         category TEXT NOT NULL
//       )
//     ''');
//     // قم بإضافة البيانات الأولية هنا إذا كنت تريد ذلك
//     await _insertInitialData(db);
//   }

//   // دالة لإضافة البيانات الأولية
//   Future<void> _insertInitialData(Database db) async {
//     final initialDishes = {
//       'amjed': [
//         {
//           'image': 'images/salad4.png',
//           'title': 'Max Veg Salad',
//           'description': 'Spicy with Onion',
//           'price': '\$28'
//         },
//         {
//           'image': 'images/ice-cream.png',
//           'title': 'amje Ice Cream',
//           'description': 'Delicious  flavor',
//           'price': '\$5'
//         },
//         {
//           'image': 'images/pizza.png',
//           'title': 'Pepperoni Pizza',
//           'description': 'With  and cheese',
//           'price': '\$12'
//         },
//         {
//           'image': 'images/burger.png',
//           'title': 'Chicken Burger',
//           'description': 'With lettuce',
//           'price': '\$7'
//         },
//         {
//           'image': 'images/salad4.png',
//           'title': 'Another Salad',
//           'description': 'Fresh and Healthy',
//           'price': '\$25'
//         },
//       ],
//       'icecream': [
//         {
//           'image': 'images/ice-cream.png',
//           'title': 'amje Ice Cream',
//           'description': 'Delicious  flavor',
//           'price': '\$5'
//         },
//         {
//           'image': 'images/ice-cream.png',
//           'title': 'Classic  Cream',
//           'description': 'Classic  flavor',
//           'price': '\$4'
//         },
//       ],
//       'paizz': [
//         {
//           'image': 'images/pizza.png',
//           'title': 'Pepperoni Pizza',
//           'description': 'With pepperoni and cheese',
//           'price': '\$12'
//         },
//         {
//           'image': 'images/pizza.png',
//           'title': 'Vegetarian Pizza',
//           'description': 'With fresh vegetables and cheese',
//           'price': '\$10'
//         },
//       ],
//       'salad': [
//         {
//           'image': 'images/salad2.png',
//           'title': 'Max Veg Salad',
//           'description': 'Spicy with Onion',
//           'price': '\$28'
//         },
//         {
//           'image': 'images/salad.png',
//           'title': 'Fresh Garden Salad',
//           'description': 'Mixed greens and dressing',
//           'price': '\$22'
//         },
//         {
//           'image': 'images/salad4.png',
//           'title': ' Veg  and Salad',
//           'description': 'Healthy and delicious',
//           'price': '\$30'
//         },
//         {
//           'image': 'images/salad3.png',
//           'title': 'Chicken Caesar Salad',
//           'description': 'With grilled chicken',
//           'price': '\$35'
//         },
//       ],
//       'burger': [
//         {
//           'image': 'images/burger.png',
//           'title': 'Classic Burger',
//           'description': 'With beef and cheese',
//           'price': '\$8'
//         },
//         {
//           'image': 'images/burger.png',
//           'title': 'Chicken Burger',
//           'description': 'With lettuce and mayo',
//           'price': '\$7'
//         },
//       ],
//     };

//     initialDishes.forEach((category, dishList) {
//       for (var dishData in dishList) {
//         Dish dish = Dish(
//           image: dishData['image']!,
//           title: dishData['title']!,
//           description: dishData['description']!,
//           price: dishData['price']!,
//           category: category,
//         );
//         insert(dish);
//       }
//     });
//   }

//   // دالة لإضافة طبق جديد
//   Future<int> insert(Dish dish) async {
//     Database? db = await instance.database;
//     return await db!.insert(table, dish.toMap());
//   }

//   // دالة لجلب جميع الأطباق من فئة معينة
//   Future<List<Dish>> getDishesByCategory(String category) async {
//     Database? db = await instance.database;
//     final List<Map<String, dynamic>> maps = await db!.query(
//       table,
//       where: 'category = ?',
//       whereArgs: [category],
//     );
//     return List.generate(maps.length, (i) {
//       return Dish.fromMap(maps[i]);
//     });
//   }

//   // يمكنك إضافة المزيد من الدوال هنا لجلب طبق معين، تحديثه، حذفه، إلخ.
// }

// import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
// import 'dart:async';
// import 'dish_model.dart';

// class DatabaseHelper {
//   static final DatabaseHelper instance = DatabaseHelper._internal();

//   factory DatabaseHelper() => instance;

//   static Database? _database;

//   DatabaseHelper._internal();

//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await _initDatabase();
//     return _database!;
//   }

//   Future<Database> _initDatabase() async {
//     final path = join(await getDatabasesPath(), 'food_database.db');
//     return await openDatabase(
//       path,
//       version: 1,
//       onCreate: _onCreate,
//     );
//   }

//   Future<void> _onCreate(Database db, int version) async {
//     await db.execute('''
//       CREATE TABLE food_items (
//         id INTEGER PRIMARY KEY,
//         name TEXT,
//         image TEXT,
//         price REAL,
//         category TEXT
//       )
//     ''');
//   }

//   Future<void> insertDish(DishModel dish) async {
//     final db = await database;
//     await db.insert(
//       'food_items',
//       dish.toMap(),
//       conflictAlgorithm: ConflictAlgorithm.replace,
//     );
//   }

//   Future<List<DishModel>> getDishes() async {
//     final db = await database;
//     final List<Map<String, dynamic>> maps = await db.query('food_items');
//     return List.generate(maps.length, (i) {
//       return DishModel.fromMap(maps[i]);
//     });
//   }

//   Future<void> clearDishes() async {
//     final db = await database;
//     await db.delete('food_items');
//   }
// }

// Future<List<DishModel>> getDishes() async {
//   // تحقق من الاتصال بالإنترنت
//   var connectivityResult = await (Connectivity().checkConnectivity());
//   if (connectivityResult != ConnectivityResult.none) {
//     // إذا كان هناك اتصال بالإنترنت، جلب البيانات من Supabase وتخزينها في SQLite
//     await _syncDishesFromSupabase();
//   }
//   // استرجاع الأطباق من SQLite
//   final db = await database;
//   final result = await db.query('food_items');
//   return result.map((map) => DishModel.fromMap(map)).toList();
// }
