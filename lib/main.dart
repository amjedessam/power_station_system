import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:power_station_system/admin/add_food.dart';
import 'package:power_station_system/admin/admin_login.dart';
import 'package:power_station_system/admin/home_admin.dart';
import 'package:power_station_system/pages/bottomnav.dart';
import 'package:power_station_system/pages/home.dart';

import 'package:power_station_system/pages/onboard.dart';
import 'package:power_station_system/pages/order.dart';
import 'package:power_station_system/widget/app_constant.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:power_station_system/server/shaered_pref.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey = publishablekey;

  // تعطيل Supabase مؤقتاً
  // await Supabase.initialize(
  //   url: 'https://qzobcnwdgigfhzkprwwk.supabase.co',
  //   anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InF6b2JjbndkZ2lnZmh6a3Byd3drIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc0NTcyMDI5MCwiZXhwIjoyMDYxMjk2MjkwfQ.B8rdliEDQjVDOmZp35pVuBo9SxJUV7HcmB_ag0yU7V8',
  // );

  // تجاوز المصادقة - الذهاب للصفحة الرئيسية مباشرة
  runApp(MyApp(usid: "demo_user"));
}

class MyApp extends StatelessWidget {
  final String? usid;

  const MyApp({super.key, required this.usid});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: (usid == null || usid!.isEmpty) ? Onboard() : Bottomnav(),
    );
  }
}








