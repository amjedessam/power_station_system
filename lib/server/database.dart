import 'package:supabase_flutter/supabase_flutter.dart';

class Databasemathods {
  final supabase = Supabase.instance.client;

  Future<void> addUserDetail(Map<String, dynamic> userInfoMap, String id) async {

    await supabase.from('users').upsert(userInfoMap);
  }

  Future<void> updateUserWallet(String id, String amount) async {
    await supabase
        .from('users')
        .update({'wallet': amount})
        .eq('uuid', id);
  }

  Future<void> addFoodItem(Map<String, dynamic> itemData, String tableName) async {
    await supabase.from(tableName).insert(itemData);
  }

  Stream<List<Map<String, dynamic>>> getFoodItem(String tableName) {

    return Stream.periodic(Duration(seconds: 5)).asyncMap((_) async {
      final response = await supabase.from(tableName).select('*');
      if (response.isEmpty ) {
        print('not found food');
      }
      return List<Map<String, dynamic>>.from(response);
    });
  }
}


/*
import 'package:cloud_firestore/cloud_firestore.dart';

class Databasemathods {
  Future adduserDetail(Map<String, dynamic> userInfoMap, String id) async {
    return await FirebaseFirestore.instance
        .collection('users')
        .doc(id)
        .set(userInfoMap);
  }

  UpdateUserwallet(String id, String amount) async {
    return await FirebaseFirestore.instance
        .collection('users')
        .doc(id)
        .update({'wallet': amount});
  }

  Future addFoodItem(Map<String, dynamic> userInfoMap, String name) async {
    return await FirebaseFirestore.instance.collection(name).add(userInfoMap);
  }

  Future<Stream<QuerySnapshot>> getFoodItem(String name) async {
    return await FirebaseFirestore.instance.collection(name).snapshots();
  }
}
*/
