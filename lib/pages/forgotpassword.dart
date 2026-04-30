//import 'package:firebase_auth/firebase_auth.dart';
//import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:power_station_system/pages/singup.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Forgotpassword extends StatefulWidget {
  const Forgotpassword({super.key});

  @override
  State<Forgotpassword> createState() => _ForgotpasswordState();
}

class _ForgotpasswordState extends State<Forgotpassword> {
  TextEditingController mailcontroller = new TextEditingController();
  String email = "";
  final _formkey = GlobalKey<FormState>();


void resetPassword() async {
  try {
    await Supabase.instance.client.auth.resetPasswordForEmail(email);

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
        'Password reset email has been sent!',
        style: TextStyle(fontSize: 14.0),
      ),
    ));
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
        'Error: ${e.toString()}',
        style: TextStyle(fontSize: 14.0),
      ),
    ));
  }
}

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
          child: Column(
        children: [
          SizedBox(
            height: 70.0,
          ),
          Container(
            alignment: Alignment.topCenter,
            child: Text(
              'password recovery',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 30.0,
                  fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 10.0,
          ),
          Text(
            'enter your mail',
            style: TextStyle(
                color: Colors.white,
                fontSize: 20.0,
                fontWeight: FontWeight.bold),
          ),
          Expanded(
              child: Form(
            key: _formkey,
            child: Padding(
              padding: EdgeInsets.only(left: 10.0),
              child: ListView(children: [
                Container(
                  padding: EdgeInsets.only(left: 10.0),
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.white70, width: 2.0),
                      borderRadius: BorderRadius.circular(30)),
                  child: TextFormField(
                    controller: mailcontroller,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please enter email';
                      }
                      return null;
                    },
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                        hintText: 'Email',
                        hintStyle:
                            TextStyle(fontSize: 18.0, color: Colors.white),
                        prefixIcon: Icon(
                          Icons.person,
                          color: Colors.white70,
                          size: 30.0,
                        ),
                        border: InputBorder.none),
                  ),
                ),
                SizedBox(
                  height: 40.0,
                ),
                GestureDetector(
                  onTap: () {
                    if (_formkey.currentState!.validate()) {
                      setState(() {
                        email = mailcontroller.text;
                      });
                      resetPassword();
                    }
                  },
                  child: Container(
                    width: 140,
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10)),
                    child: Center(
                        child: Text(
                      'send email',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold),
                    )),
                  ),
                ),
                SizedBox(
                  height: 50.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'dont have an account?',
                      style: TextStyle(fontSize: 18.0, color: Colors.white),
                    ),
                    SizedBox(
                      width: 5.0,
                    ),
                    GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Singup()));
                        },
                        child: Text(
                          'create',
                          style: TextStyle(
                              fontSize: 20.0,
                              color: Color.fromRGBO(225, 184, 166, 6),
                              fontWeight: FontWeight.w500),
                        )),
                  ],
                )
              ]),
            ),
          )),
        ],
      )),
    );
  }
}
