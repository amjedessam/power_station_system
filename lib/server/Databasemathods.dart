// import 'package:supabase_flutter/supabase_flutter.dart';

// class Databasemathods {
//   final supabase = Supabase.instance.client;

//   Future<void> addUserDetail(
//       Map<String, dynamic> userInfoMap, String id) async {
//     await supabase.from('users').upsert(userInfoMap);
//   }

//   Future<void> updateUserWallet(String id, String amount) async {
//     await supabase.from('users').update({'wallet': amount}).eq('uuid', id);
//   }

//   Future<void> addFoodItem(
//       Map<String, dynamic> itemData, String tableName) async {
//     await supabase.from(tableName).insert(itemData);
//   }

//   Future<List<Map<String, dynamic>>> getFoodItem(String tableName) async {
//     try {
//       final response = await supabase.from(tableName).select('*');
//       return List<Map<String, dynamic>>.from(response);
//     } catch (e) {
//       print('Error fetching data from $tableName: $e');
//       return [];
//     }
//   }
// }
