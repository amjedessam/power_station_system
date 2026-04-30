import 'package:power_station_system/server/cart.dart';

List<cartItem> cartItems = [];

void addToCart(cartItem item) {
  // البحث عن العنصر في السلة
  final existingItem = cartItems.firstWhere(
    (cartItem) => cartItem.title == item.title,
    orElse: () => cartItem(
        title: "",
        image: "",
        price: 0,
        quantity: 0), // إذا لم يتم العثور على العنصر
  );

  if (existingItem.title == "") {
    // إذا لم يوجد العنصر في السلة، أضفه
    cartItems.add(item);
  } else {
    // إذا كان العنصر موجودًا، قم بتحديث الكمية
    // existingItem.quantity += item.quantity;
    existingItem.quantity += item.quantity;
  }
}

void removeFromCart(cartItem item) {
  // حذف العنصر من السلة
  cartItems.removeWhere((cartItem) => cartItem.title == item.title);
}
/**import 'models/cart_item.dart';

List<cartItem> cartItems = [];

void addToCart(cartItem item) {
  // البحث عن العنصر في السلة
  final existingItem = cartItems.firstWhere(
    (cartItem) => cartItem.title == item.title,
    orElse: () => cartItem(title: "", image: "", price: 0, quantity: 0), // إذا لم يتم العثور على العنصر
  );

  if (existingItem.title == "") {
    // إذا لم يوجد العنصر في السلة، أضفه
    cartItems.add(item);
  } else {
    // إذا كان العنصر موجودًا، قم بتحديث الكمية
    existingItem.quantity += item.quantity;
  }
}

void removeFromCart(cartItem item) {
  // حذف العنصر من السلة
  cartItems.removeWhere((cartItem) => cartItem.title == item.title);
}
 */