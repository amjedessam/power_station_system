// import 'dart:io';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:power_station_system/server/database.dart';
// import 'package:power_station_system/server/database_helper.dart';
// import 'package:power_station_system/server/dish_model.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class FoodRepository {
//   final Databasemathods databaseMethods = Databasemathods();

//   // تحديث الدالة لتقبل الفئة (category)
//   Future<List<DishModel>> getDishes({String category = 'all'}) async {
//     List<DishModel> dishes = [];

//     if (category == 'all' || category == 'Burger') {
//       final response = await databaseMethods.getFoodItem('Burger');
//       for (var item in response) {
//         dishes.add(DishModel.fromMap(item));
//       }
//     }

//     if (category == 'all' || category == 'Pizza') {
//       final response = await databaseMethods.getFoodItem('Pizza');
//       for (var item in response) {
//         dishes.add(DishModel.fromMap(item));
//       }
//     }

//     if (category == 'all' || category == 'Salad') {
//       final response = await databaseMethods.getFoodItem('Salad');
//       for (var item in response) {
//         dishes.add(DishModel.fromMap(item));
//       }
//     }

//     if (category == 'all' || category == 'Ice_cream') {
//       final response = await databaseMethods.getFoodItem('Ice_cream');
//       for (var item in response) {
//         dishes.add(DishModel.fromMap(item));
//       }
//     }

//     return dishes;
//   }
// }
