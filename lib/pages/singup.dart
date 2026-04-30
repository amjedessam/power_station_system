// //import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:power_station_system/pages/bottomnav.dart';
// import 'package:power_station_system/pages/hh.dart';
// import 'package:power_station_system/server/database.dart';
// import 'package:power_station_system/server/shaered_pref.dart';

// import 'package:power_station_system/widget/widget_support.dart';
// import 'package:random_string/random_string.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class Singup extends StatefulWidget {
//   const Singup({super.key});

//   @override
//   State<Singup> createState() => _SingupState();
// }

// class _SingupState extends State<Singup> {
//   String Email = "", Password = "", name = "";
//   TextEditingController namecontroller = new TextEditingController();
//   TextEditingController passwordcontroller = new TextEditingController();
//   TextEditingController mailcontroller = new TextEditingController();
//   final _formkey = GlobalKey<FormState>();

//   registration() async {
//     if (Password.isNotEmpty) {
//       try {
//         final response = await Supabase.instance.client.auth.signUp(
//   email: Email,
//   password: Password,
// );

// if (response.user != null) {
//    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//             backgroundColor: Colors.redAccent,
//             content: Text(
//               'Registered Successfully',
//               style: TextStyle(
//                 fontSize: 20.0,
//               ),
//             )));
//         String id = randomAlphaNumeric(10);
//         Map<String, dynamic> adduserinfo = {
//           'uuid': id,
//           'name': namecontroller.text,
//           'email': mailcontroller.text,
//           'wallet': '0',
//         };
//         await Databasemathods().addUserDetail(adduserinfo, id);
//         await SharedprefernceHelper().saveUserName(namecontroller.text);
//         await SharedprefernceHelper().saveUserEmail(mailcontroller.text);
//         await SharedprefernceHelper().saveUserWallet('0');
//         await SharedprefernceHelper().saveUserId(id);
//         Navigator.pushReplacement(
//             context, MaterialPageRoute(builder: (context) => Bottomnav()));
// } else  {
  
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//       backgroundColor: Colors.orangeAccent,
//       content: Text(
//         'Password provided is too weak',
//         style: TextStyle(fontSize: 18.0),
//       ),
//     ));
 
// }
       
//       } catch (e) {
//          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//               backgroundColor: Colors.orangeAccent,
//               content: Text(e.toString(),
//                 style: TextStyle(fontSize: 18.0),
//               )));
//         print(e.toString());
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//           child: Stack(
//         children: [
//           Container(
//             width: MediaQuery.of(context).size.width,
//             height: MediaQuery.of(context).size.height / 2.5,
//             decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                     colors: [
//                   Color(0xFFff5c30),
//                   Color(0xFFe74b1a),
//                 ])),
//           ),
//           Container(
//             margin:
//                 EdgeInsets.only(top: MediaQuery.of(context).size.height / 3),
//             height: MediaQuery.of(context).size.height / 2,
//             width: MediaQuery.of(context).size.width,
//             decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(40),
//                     topRight: Radius.circular(40))),
//             child: Text(''),
//           ),
//           Container(
//             margin: EdgeInsets.only(top: 60.0, left: 20.0, right: 20.0),
//             child: Column(
//               children: [
//                 Center(
//                   child: Image.asset(
//                     'images/logo.png',
//                     width: MediaQuery.of(context).size.width / 1.5,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 SizedBox(
//                   height: 50.0,
//                 ),
//                 Material(
//                   elevation: 5.0,
//                   borderRadius: BorderRadius.circular(20),
//                   child: Container(
//                     padding: EdgeInsets.only(left: 20.0, right: 20.0),
//                     width: MediaQuery.of(context).size.width,
//                     height: MediaQuery.of(context).size.height / 1.8,
//                     decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(20)),
//                     child: Form(
//                       key: _formkey,
//                       child: Column(children: [
//                         SizedBox(
//                           height: 30.0,
//                         ),
//                         Text(
//                           'Sign up',
//                           style: Appwidget.Headlinetextfeilsayle(),
//                         ),
//                         SizedBox(
//                           height: 30.0,
//                         ),
//                         TextFormField(
//                           controller: namecontroller,
//                           validator: ((value) {
//                             if (value == null || value.isEmpty) {
//                               return 'pleas enter Name';
//                             }
//                             return null;
//                           }),
//                           decoration: InputDecoration(
//                               hintText: 'name',
//                               hintStyle: Appwidget.semibooltextfeilsayle(),
//                               prefixIcon: Icon(Icons.person_outline)),
//                         ),
//                         SizedBox(
//                           height: 30.0,
//                         ),
//                         TextFormField(
//                           controller: mailcontroller,
//                           validator: ((value) {
//                             if (value == null || value.isEmpty) {
//                               return 'pleas enter E-mail';
//                             }
//                             return null;
//                           }),
//                           decoration: InputDecoration(
//                               hintText: 'Email',
//                               hintStyle: Appwidget.semibooltextfeilsayle(),
//                               prefixIcon: Icon(Icons.email_outlined)),
//                         ),
//                         SizedBox(
//                           height: 30.0,
//                         ),
//                         TextFormField(
//                           controller: passwordcontroller,
//                           validator: ((value) {
//                             if (value == null || value.isEmpty) {
//                               return 'pleas enter password';
//                             }
//                             return null;
//                           }),
//                           obscureText: true,
//                           decoration: InputDecoration(
//                               hintText: 'Password',
//                               hintStyle: Appwidget.semibooltextfeilsayle(),
//                               prefixIcon: Icon(Icons.password_outlined)),
//                         ),
//                         SizedBox(
//                           height: 40.0,
//                         ),
//                         GestureDetector(
//                           onTap: () async {
//                             if (_formkey.currentState!.validate()) {
//                               setState(() {
//                                 Email = mailcontroller.text;
//                                 name = namecontroller.text;
//                                 Password = passwordcontroller.text;
//                               });
//                             }
//                             registration();
//                           },
//                           child: Material(
//                             borderRadius: BorderRadius.circular(20),
//                             elevation: 5.0,
//                             child: Container(
//                               padding: EdgeInsets.symmetric(vertical: 8.0),
//                               decoration: BoxDecoration(
//                                   color: Color(0xffff5722),
//                                   borderRadius: BorderRadius.circular(20)),
//                               width: 200,
//                               child: Center(
//                                 child: Text(
//                                   'SING UP ',
//                                   style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 18.0,
//                                       fontFamily: 'Poppins1',
//                                       fontWeight: FontWeight.bold),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ]),
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: 70.0,
//                 ),
//                 GestureDetector(
//                   onTap: () {
//                     Navigator.push(
//                         context, MaterialPageRoute(builder: (context) => Hh()));
//                   },
//                   child: Text(
//                     " Already have an account? Login",
//                     style: Appwidget.semibooltextfeilsayle(),
//                   ),
//                 )
//               ],
//             ),
//           )
//         ],
//       )),
//     );
//   }
// }

//import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:power_station_system/pages/bottomnav.dart';
import 'package:power_station_system/pages/hh.dart';
import 'package:power_station_system/server/database.dart';
import 'package:power_station_system/server/shaered_pref.dart';

import 'package:power_station_system/widget/widget_support.dart';
import 'package:random_string/random_string.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Singup extends StatefulWidget {
  const Singup({super.key});

  @override
  State<Singup> createState() => _SingupState();
}

class _SingupState extends State<Singup> {
  String Email = "", Password = "", name = "";
  TextEditingController namecontroller = new TextEditingController();
  TextEditingController passwordcontroller = new TextEditingController();
  TextEditingController mailcontroller = new TextEditingController();
  final _formkey = GlobalKey<FormState>();

  registration() async {
    if (Password.isNotEmpty) {
      try {
        final response = await Supabase.instance.client.auth.signUp(
          email: Email,
          password: Password,
        );

        if (response.user != null) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              backgroundColor: Colors.greenAccent,
              content: Text(
                'Registered Successfully',
                style: TextStyle(
                  fontSize: 20.0,
                ),
              )));
          String id = randomAlphaNumeric(10);
          Map<String, dynamic> adduserinfo = {
            'uuid': id,
            'name': namecontroller.text,
            'email': mailcontroller.text,
            'wallet': '0',
          };
          await Databasemathods().addUserDetail(adduserinfo, id);
          await SharedprefernceHelper().saveUserName(namecontroller.text);
          await SharedprefernceHelper().saveUserEmail(mailcontroller.text);
          await SharedprefernceHelper().saveUserWallet('0');
          await SharedprefernceHelper().saveUserId(id);
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) => Bottomnav()));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: Colors.orangeAccent,
            content: Text(
              'Password provided is too weak',
              style: TextStyle(fontSize: 18.0),
            ),
          ));
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: Colors.orangeAccent,
            content: Text(
              e.toString(),
              style: TextStyle(fontSize: 18.0),
            )));
        print(e.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
          ),
          Container(
            margin: EdgeInsets.only(top: 60.0, left: 20.0, right: 20.0),
            child: SingleChildScrollView(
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
                      height: MediaQuery.of(context).size.height / 1.8,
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
                            'Sign up',
                            style: Appwidget.Headlinetextfeilsayle(),
                          ),
                          SizedBox(
                            height: 30.0,
                          ),
                          TextFormField(
                            controller: namecontroller,
                            validator: ((value) {
                              if (value == null || value.isEmpty) {
                                return 'pleas enter Name';
                              }
                              return null;
                            }),
                            decoration: InputDecoration(
                                hintText: 'name',
                                hintStyle: Appwidget.semibooltextfeilsayle(),
                                prefixIcon: Icon(Icons.person_outline)),
                          ),
                          SizedBox(
                            height: 30.0,
                          ),
                          TextFormField(
                            controller: mailcontroller,
                            validator: ((value) {
                              if (value == null || value.isEmpty) {
                                return 'pleas enter E-mail';
                              }
                              return null;
                            }),
                            decoration: InputDecoration(
                                hintText: 'Email',
                                hintStyle: Appwidget.semibooltextfeilsayle(),
                                prefixIcon: Icon(Icons.email_outlined)),
                          ),
                          SizedBox(
                            height: 30.0,
                          ),
                          TextFormField(
                            controller: passwordcontroller,
                            validator: ((value) {
                              if (value == null || value.isEmpty) {
                                return 'pleas enter password';
                              }
                              return null;
                            }),
                            obscureText: true,
                            decoration: InputDecoration(
                                hintText: 'Password',
                                hintStyle: Appwidget.semibooltextfeilsayle(),
                                prefixIcon: Icon(Icons.password_outlined)),
                          ),
                          SizedBox(
                            height: 40.0,
                          ),
                          GestureDetector(
                            onTap: () async {
                              if (_formkey.currentState!.validate()) {
                                setState(() {
                                  Email = mailcontroller.text;
                                  name = namecontroller.text;
                                  Password = passwordcontroller.text;
                                });
                              }
                              registration();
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
                                    'SING UP ',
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
                    height: 70.0,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Hh()));
                    },
                    child: Row(
                      children: [
                        Text("Already have an account?"),
                        Text("Login",
                            style: TextStyle(color: Colors.blueAccent)),
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      )),
    );
  }
}
