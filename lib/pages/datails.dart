import 'package:flutter/material.dart';
import 'package:power_station_system/pages/order.dart';
import 'package:power_station_system/server/cart.dart';
import 'package:power_station_system/server/cart_data.dart';
import 'package:power_station_system/widget/widget_support.dart';

class Datails extends StatefulWidget {
  final int dishindex;
  final Map<String, dynamic> dishdata;

  Datails({
    required this.dishindex,
    required this.dishdata,
  });
  

  @override
  State<Datails> createState() => _DatailsState();
}

class _DatailsState extends State<Datails> {
  int a = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 50.0, left: 20.0, right: 20.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          GestureDetector(
            onTap: (() {
              Navigator.pop(context);
            }),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.black,
            ),
          ),
          Image.network(
            widget.dishdata['Image']!,
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height / 2.5,
            fit: BoxFit.contain,
          ),
          SizedBox(
            height: 15.0,
          ),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.dishdata['Name']??"",
                    style: Appwidget.semibooltextfeilsayle(),
                  ),
                ],
              ),
              Spacer(),
              GestureDetector(
                onTap: () {
                  if (a > 1) {
                    --a;
                  }
                  setState(() {});
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8)),
                  child: Icon(
                    Icons.remove,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(
                width: 20.0,
              ),
              Text(
                a.toString(),
                style: Appwidget.semibooltextfeilsayle(),
              ),
              SizedBox(
                width: 20.0,
              ),
              GestureDetector(
                onTap: () {
                  ++a;
                  setState(() {});
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8)),
                  child: Icon(
                    Icons.add,
                    color: Colors.white,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 20.0,
          ),
          Text(
            widget.dishdata['Details']??" ",
            maxLines: 3,
            style: Appwidget.Lighttextfeilsayle(),
          ),
          SizedBox(
            height: 30.0,
          ),
          Row(
            children: [
              Text(
                'Delveriy time',
                style: Appwidget.semibooltextfeilsayle(),
              ),
              SizedBox(
                width: 25.0,
              ),
              Icon(
                Icons.alarm,
                color: Colors.black54,
              ),
              SizedBox(
                width: 5.0,
              ),
              Text(
                '30 min',
                style: Appwidget.semibooltextfeilsayle(),
              )
            ],
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 40.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total price',
                      style: Appwidget.semibooltextfeilsayle(),
                    ),
                    Text(
                      '\$${(widget.dishdata['Price']??0.00) * a}',
                      style: Appwidget.Headlinetextfeilsayle(),
                    )
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    addToCart(cartItem(
                      title: widget.dishdata['Name']!,
                      image: widget.dishdata['Image']!,
                      price: 
                          (widget.dishdata['Price']??0.00),
                      quantity: a,
                    ));
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('تم اضافه الصنف الى السله')));
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width / 2,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Add to cart',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.0,
                              fontFamily: 'Poppins'),
                        ),
                        SizedBox(
                          width: 30.0,
                        ),
                        Container(
                          padding: EdgeInsets.all(3),
                          decoration: BoxDecoration(
                              color: Colors.grey,
                              borderRadius: BorderRadius.circular(8)),
                          child: Icon(
                            Icons.shopping_cart_outlined,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          )
        ]),
      ),
    );
  }
}
