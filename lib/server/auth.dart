



import 'package:supabase_flutter/supabase_flutter.dart';

class AuthMethods {
  final SupabaseClient _supabase = Supabase.instance.client;


  Future<User?> getCurrentUser() async {
    return _supabase.auth.currentUser;
  }


  Future<bool> signOut() async {
    try {
      await _supabase.auth.signOut();
      return true;
    } catch (e) {
      print("Error signing out: $e");
      return false;
    }
  }

  Future<bool> deleteUser() async {
    /*
    -- Supabase SQL function example:
create or replace function delete_user(uid uuid)
returns void as $$
begin
  delete from auth.users where id = uid;
end;
$$ language plpgsql security definer;
*/
    try {
      final user = _supabase.auth.currentUser;
      final session = _supabase.auth.currentSession;

      if (user != null && session != null) {
        final response = await _supabase.rpc(
          'delete_user', // تأكد من أنك أنشأت هذه الدالة في Supabase
          params: {'uid': user.id},
        );

        if (response.error != null) {
          print("Error from RPC: ${response.error!.message}");
          return false;
        }

        await signOut();
        return true;
      }
      return false;
    } catch (e) {
      print("Error deleting user: $e");
      return false;
    }
  }
}

/*
import 'package:firebase_auth/firebase_auth.dart';

class AuthMethods {
  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<User?> getCurrentUser() async {
    return await auth.currentUser;
  }

  Future<bool> SignOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      return true;
    } catch (e) {
      print("Error signing out: $e");
      return false;
    }
  }

  Future<bool> deleteuser() async {
    try {
      User? user = await FirebaseAuth.instance.currentUser;
      if (user != null) {
        await user.delete();
        return true;
      }
      return false;
    } catch (e) {
      print("Error deleting user: $e");
      return false;
    }
  }
}
*/