import 'package:flutter/material.dart';
import 'package:power_station_system/pages/datails.dart';
import 'package:power_station_system/server/database.dart' as db;
import 'package:power_station_system/server/shaered_pref.dart';
import 'package:power_station_system/widget/widget_support.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  bool icecream = false, paizz = false, salad = false, burger = true;
  late Stream<List<Map<String, dynamic>>> foodItems;
  



  String? userName;

  Future<void> loadUserName() async {
    String? name = await SharedprefernceHelper().getUserName();
    setState(() {
      userName = name;
    });
  }
  @override
  void initState() {
    super.initState();
       loadUserName();
    foodItems = db.Databasemathods().getFoodItem("Burger");
  }

Widget allitems() {
  return StreamBuilder<List<Map<String, dynamic>>>(
    stream: foodItems,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return Center(child: CircularProgressIndicator());
      }

      if (snapshot.hasError) {
        print('Error: ${snapshot.error}');
        return Center(child: Text('Error: ${snapshot.error}'));
      }

      if (!snapshot.hasData || snapshot.data!.isEmpty) {
        return Center(child: Text('No food items found.'));
      }

      return Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        margin: EdgeInsets.only(right: 20.0), 
        child: GridView.builder(
          padding: EdgeInsets.zero,
          itemCount: snapshot.data!.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(), 
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, 
            crossAxisSpacing: 20, 
            mainAxisSpacing: 15, 
            childAspectRatio: 0.7, 
          ),
          itemBuilder: (context, index) {
            final foodItem = snapshot.data![index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Datails(
                      dishindex: index,
                      dishdata: snapshot.data![index],
                    ),
                  ),
                );
              },
              child: Material(
                elevation: 5.0,
                borderRadius: BorderRadius.circular(20),
                child: Container( 
                  margin: const EdgeInsets.symmetric(horizontal: 5.0), 
                  padding: EdgeInsets.all(16), 
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                    boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.network(
                            foodItem['Image'],
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        foodItem['Name'] ?? 'Unnamed Food',
                        style: Appwidget.semibooltextfeilsayle(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 5),
                      Text(
                        foodItem['Details'] ?? 'No description',
                        style: Appwidget.Lighttextfeilsayle(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 5),
                      Text(
                        '\$${foodItem['Price'] ?? '0.00'}',
                        style: Appwidget.semibooltextfeilsayle(),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      );
    },
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: 35.0, left: 15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(userName != null ? 'Welcome, $userName!' : 'Loading...',
                    style: Appwidget.boldtextfeilsayle()),
                Container(
                  margin: EdgeInsets.only(right: 20.0),
                  padding: EdgeInsets.all(3),
                  decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8)),
                  child: Icon(
                    Icons.shopping_cart_outlined,
                    color: Colors.white,
                  ),
                ),
              ]),
              SizedBox(
                height: 10.0,
              ),
              Text("Delicious Food,", style: Appwidget.Headlinetextfeilsayle()),
              Text("Discover and Get Great Food,",
                  style: Appwidget.Lighttextfeilsayle()),
              SizedBox(
                height: 20.0,
              ),
              Container(
                  margin: EdgeInsets.only(right: 20.0), child: showitem()),
              SizedBox(
                height: 15.0,
              ),
              allitems(), 
            ],
          ),
        ),
      ),
    );
  }

  Widget showitem() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () {
            icecream = true;
            paizz = false;
            burger = false;
            salad = false;
            setState(() {
              foodItems = db.Databasemathods().getFoodItem("Ice_cream");
            });
          },
          child: Material(
            elevation: 5.0,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                  color: icecream ? Colors.black : Colors.white,
                  borderRadius: BorderRadius.circular(10)),
              padding: EdgeInsets.all(8),
              child: Image.asset(
                "images/ice-cream.png",
                height: 40,
                width: 40,
                fit: BoxFit.cover,
                color: icecream ? Colors.white : Colors.black,
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            icecream = false;
            paizz = true;
            burger = false;
            salad = false;
            setState(() {
              foodItems = db.Databasemathods().getFoodItem("Pizza");
            });
          },
          child: Material(
            elevation: 5.0,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                  color: paizz ? Colors.black : Colors.white,
                  borderRadius: BorderRadius.circular(10)),
              padding: EdgeInsets.all(8),
              child: Image.asset(
                "images/pizza.png",
                height: 40,
                width: 40,
                fit: BoxFit.cover,
                color: paizz ? Colors.white : Colors.black,
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            icecream = false;
            paizz = false;
            burger = false;
            salad = true;
            setState(() {
              foodItems = db.Databasemathods().getFoodItem("Salad");
            });
          },
          child: Material(
            elevation: 5.0,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                  color: salad ? Colors.black : Colors.white,
                  borderRadius: BorderRadius.circular(10)),
              padding: EdgeInsets.all(8),
              child: Image.asset(
                "images/salad.png",
                height: 40,
                width: 40,
                fit: BoxFit.cover,
                color: salad ? Colors.white : Colors.black,
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            icecream = false;
            paizz = false;
            burger = true;
            salad = false;
            setState(() {
              foodItems = db.Databasemathods().getFoodItem("Burger");
            });
          },
          child: Material(
            elevation: 5.0,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                  color: burger ? Colors.black : Colors.white,
                  borderRadius: BorderRadius.circular(10)),
              padding: EdgeInsets.all(8),
              child: Image.asset(
                "images/burger.png",
                height: 40,
                width: 40,
                fit: BoxFit.cover,
                color: burger ? Colors.white : Colors.black,
              ),
            ),
          ),
        ),
      ],
    );
  }
}




// import 'package:flutter/material.dart';
// import 'package:power_station_system/pages/datails.dart';
// import 'package:power_station_system/server/database.dart' as db;
// import 'package:power_station_system/server/shaered_pref.dart';
// import 'package:power_station_system/widget/widget_support.dart';

// class Home extends StatefulWidget {
//   const Home({super.key});

//   @override
//   State<Home> createState() => _HomeState();
// }

// class _HomeState extends State<Home> {

//   bool icecream = false, paizz = false, salad = false, burger = true;
//   late Stream<List<Map<String, dynamic>>> foodItems;
  



//   String? userName;

//   Future<void> loadUserName() async {
//     String? name = await SharedprefernceHelper().getUserName();
//     setState(() {
//       userName = name;
//     });
//   }
//   @override
//   void initState() {
//     super.initState();
//        loadUserName();
//     foodItems = db.Databasemathods().getFoodItem("Burger");
//   }


//   Widget allitems() {
//     return StreamBuilder<List<Map<String, dynamic>>>(
//       stream: foodItems,

//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         }

//         if (snapshot.hasError) {
//           print('Error: ${snapshot.error}');
//           return Center(child: Text('Error: ${snapshot.error}'));
//         }

//         if (!snapshot.hasData || snapshot.data!.isEmpty) {
//           return Center(child: Text('No food items found.'));
//         }

//         return Container(
//           padding: EdgeInsets.symmetric(vertical: 10),
//           child: ListView.builder(
//             padding: EdgeInsets.zero,
//             itemCount: snapshot.data!.length,
//             shrinkWrap: true,
//             scrollDirection: Axis.vertical,
//             itemBuilder: (context, index) {
//               final foodItem = snapshot.data![index];
//               return GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                           builder: (context) => Datails(
//                                 dishindex: index,
//                                 dishdata: snapshot.data![index],
//                               )));
//                 },
//                 child: Container(
//                   margin: EdgeInsets.only(right: 20.0, bottom: 20.0),
//                   child: Material(
//                     elevation: 5.0,
//                     borderRadius: BorderRadius.circular(20),
//                     child: Container(
//                       padding: EdgeInsets.all(14),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Image.network(
//                             foodItem[
//                                 'Image'], // يمكنك تغيير الصورة حسب البيانات
//                             height: 150,
//                             width: 150,
//                             fit: BoxFit.cover,
//                           ),
//                           Text(
//                             foodItem['Name'] ??
//                                 'Unnamed Food', // استخدام الاسم من Supabase
//                             style: Appwidget.semibooltextfeilsayle(),
//                           ),
//                           SizedBox(
//                             height: 5.0,
//                           ),
//                           Text(
//                             foodItem['Details'] ?? 'No description',
//                             style: Appwidget.Lighttextfeilsayle(),
//                           ),
//                           SizedBox(
//                             height: 5.0,
//                           ),
//                           Text(
//                             '\$${foodItem['Price'] ?? '0.00'}',
//                             style: Appwidget.semibooltextfeilsayle(),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Container(
//           margin: EdgeInsets.only(top: 50.0, left: 20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
//                 Text(userName != null ? 'Welcome, $userName!' : 'Loading...',
//                     style: Appwidget.boldtextfeilsayle()),
//                 Container(
//                   margin: EdgeInsets.only(right: 20.0),
//                   padding: EdgeInsets.all(3),
//                   decoration: BoxDecoration(
//                       color: Colors.black,
//                       borderRadius: BorderRadius.circular(8)),
//                   child: Icon(
//                     Icons.shopping_cart_outlined,
//                     color: Colors.white,
//                   ),
//                 ),
//               ]),
//               SizedBox(
//                 height: 20.0,
//               ),
//               Text("Delicious Food,", style: Appwidget.Headlinetextfeilsayle()),
//               Text("Discover and Get Great Food,",
//                   style: Appwidget.Lighttextfeilsayle()),
//               SizedBox(
//                 height: 20.0,
//               ),
//               Container(
//                   margin: EdgeInsets.only(right: 20.0), child: showitem()),
//               SizedBox(
//                 height: 30.0,
//               ),
//               allitems(), 
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget showitem() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         GestureDetector(
//           onTap: () {
//             icecream = true;
//             paizz = false;
//             burger = false;
//             salad = false;
//             setState(() {
//               foodItems = db.Databasemathods().getFoodItem("Ice_cream");
//             });
//           },
//           child: Material(
//             elevation: 5.0,
//             borderRadius: BorderRadius.circular(10),
//             child: Container(
//               decoration: BoxDecoration(
//                   color: icecream ? Colors.black : Colors.white,
//                   borderRadius: BorderRadius.circular(10)),
//               padding: EdgeInsets.all(8),
//               child: Image.asset(
//                 "images/ice-cream.png",
//                 height: 40,
//                 width: 40,
//                 fit: BoxFit.cover,
//                 color: icecream ? Colors.white : Colors.black,
//               ),
//             ),
//           ),
//         ),
//         GestureDetector(
//           onTap: () {
//             icecream = false;
//             paizz = true;
//             burger = false;
//             salad = false;
//             setState(() {
//               foodItems = db.Databasemathods().getFoodItem("Pizza");
//             });
//           },
//           child: Material(
//             elevation: 5.0,
//             borderRadius: BorderRadius.circular(10),
//             child: Container(
//               decoration: BoxDecoration(
//                   color: paizz ? Colors.black : Colors.white,
//                   borderRadius: BorderRadius.circular(10)),
//               padding: EdgeInsets.all(8),
//               child: Image.asset(
//                 "images/pizza.png",
//                 height: 40,
//                 width: 40,
//                 fit: BoxFit.cover,
//                 color: paizz ? Colors.white : Colors.black,
//               ),
//             ),
//           ),
//         ),
//         GestureDetector(
//           onTap: () {
//             icecream = false;
//             paizz = false;
//             burger = false;
//             salad = true;
//             setState(() {
//               foodItems = db.Databasemathods().getFoodItem("Salad");
//             });
//           },
//           child: Material(
//             elevation: 5.0,
//             borderRadius: BorderRadius.circular(10),
//             child: Container(
//               decoration: BoxDecoration(
//                   color: salad ? Colors.black : Colors.white,
//                   borderRadius: BorderRadius.circular(10)),
//               padding: EdgeInsets.all(8),
//               child: Image.asset(
//                 "images/salad.png",
//                 height: 40,
//                 width: 40,
//                 fit: BoxFit.cover,
//                 color: salad ? Colors.white : Colors.black,
//               ),
//             ),
//           ),
//         ),
//         GestureDetector(
//           onTap: () {
//             icecream = false;
//             paizz = false;
//             burger = true;
//             salad = false;
//             setState(() {
//               foodItems = db.Databasemathods().getFoodItem("Burger");
//             });
//           },
//           child: Material(
//             elevation: 5.0,
//             borderRadius: BorderRadius.circular(10),
//             child: Container(
//               decoration: BoxDecoration(
//                   color: burger ? Colors.black : Colors.white,
//                   borderRadius: BorderRadius.circular(10)),
//               padding: EdgeInsets.all(8),
//               child: Image.asset(
//                 "images/burger.png",
//                 height: 40,
//                 width: 40,
//                 fit: BoxFit.cover,
//                 color: burger ? Colors.white : Colors.black,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }




