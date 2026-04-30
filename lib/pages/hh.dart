//import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:power_station_system/pages/bottomnav.dart';
import 'package:power_station_system/pages/forgotpassword.dart';

import 'package:power_station_system/pages/singup.dart';
import 'package:power_station_system/widget/widget_support.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Hh extends StatefulWidget {
  const Hh({super.key});

  @override
  State<Hh> createState() => _HhState();
}

class _HhState extends State<Hh> {
  String email = "", Password = "";

  final _formkey = GlobalKey<FormState>();
  TextEditingController useremaiilcontroller = new TextEditingController();
  TextEditingController userepasswordcontroller = new TextEditingController();


void userLogin() async {
  final supabase = Supabase.instance.client;

  try {
    final response = await supabase.auth.signInWithPassword(
      email: email,
      password: Password,
    );
     print(response.user);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Bottomnav()),
    );
  } on AuthException catch (e) {
    String message = '';
    if (e.message.toLowerCase().contains('invalid login credentials')) {
      message = 'البريد الإلكتروني أو كلمة المرور غير صحيحة';
    } else {
      message = e.message;
    }

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
        message,
        style: TextStyle(fontSize: 18.0, color: Colors.black),
      ),
    ));
  } catch (e) {

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
        'حدث خطأ، حاول مرة أخرى',
        style: TextStyle(fontSize: 18.0, color: Colors.black),
      ),
    ));
  }
}

  /*
  userlogin() async {
    try {
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: Password);
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => Bottomnav()));
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(
          'no user found for that email',
          style: TextStyle(fontSize: 18.0, color: Colors.black),
        )));
      } else if (e.code == 'wrong-password') {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(
          'worng password provided by user',
          style: TextStyle(fontSize: 18.0, color: Colors.black),
        )));
      }
    }
  }
*/
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height / 2.5,
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                    Color(0xFFff5c30),
                    Color(0xFFe74b1a),
                  ])),
            ),
            Container(
              margin:
                  EdgeInsets.only(top: MediaQuery.of(context).size.height / 3),
              height: MediaQuery.of(context).size.height / 2,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40))),
              child: Text(''),
            ),
            Container(
              margin: EdgeInsets.only(top: 50.0, left: 20.0, right: 20.0),
              child: Column(
                children: [
                  Center(
                    child: Image.asset(
                      'images/logo.png',
                      width: MediaQuery.of(context).size.width / 1.5,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(
                    height: 50.0,
                  ),
                  Material(
                    elevation: 5.0,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: EdgeInsets.only(left: 20.0, right: 20.0),
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height / 2,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20)),
                      child: Form(
                        key: _formkey,
                        child: Column(children: [
                          SizedBox(
                            height: 30.0,
                          ),
                          Text(
                            'Login',
                            style: Appwidget.Headlinetextfeilsayle(),
                          ),
                          SizedBox(
                            height: 30.0,
                          ),
                          TextFormField(
                            controller: useremaiilcontroller,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'please enter email';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                                hintText: 'Email',
                                hintStyle: Appwidget.semibooltextfeilsayle(),
                                prefixIcon: Icon(Icons.email_outlined)),
                          ),
                          SizedBox(
                            height: 30.0,
                          ),
                          TextFormField(
                            controller: userepasswordcontroller,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'please enter password';
                              }
                              return null;
                            },
                            obscureText: true,
                            decoration: InputDecoration(
                                hintText: 'Password',
                                hintStyle: Appwidget.semibooltextfeilsayle(),
                                prefixIcon: Icon(Icons.password_outlined)),
                          ),
                          SizedBox(
                            height: 20.0,
                          ),
                          GestureDetector(
                            onTap: (() {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Forgotpassword()));
                            }),
                            child: Container(
                              alignment: Alignment.topRight,
                              child: Text(
                                'Forqot Password?',
                                style: Appwidget.semibooltextfeilsayle(),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 40.0,
                          ),
                          GestureDetector(
                            onTap: () {
                              if (_formkey.currentState!.validate()) {
                                setState(() {
                                  email = useremaiilcontroller.text;
                                  Password = userepasswordcontroller.text;
                                });
                              }
                              userLogin();
                            },
                            child: Material(
                              borderRadius: BorderRadius.circular(20),
                              elevation: 5.0,
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 8.0),
                                decoration: BoxDecoration(
                                    color: Color(0xffff5722),
                                    borderRadius: BorderRadius.circular(20)),
                                width: 200,
                                child: Center(
                                  child: Text(
                                    'LOGIN',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18.0,
                                        fontFamily: 'Poppins1',
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ]),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 90.0,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Singup()));
                    },
                    child: Row(
                      children: [
                        Text("Don't have an account?",
                            style: TextStyle(fontSize: 16.0)),
                        Text("Sign up",
                            style: TextStyle(
                                fontSize: 16.0, color: Colors.blueAccent)),
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
