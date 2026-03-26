import 'package:flutter/material.dart';
import 'checkout_page.dart';

class CartPage extends StatefulWidget {
  final Map<String, dynamic> cart;

  CartPage({required this.cart});

  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  void removeItem(String name) {
    setState(() {
      widget.cart.remove(name);
    });
  }

  void addQty(String name) {
    setState(() {
      widget.cart[name]['qty'] += 1;
    });
  }

  void subQty(String name) {
    setState(() {
      if (widget.cart[name]['qty'] > 1) {
        widget.cart[name]['qty'] -= 1;
      } else {
        widget.cart.remove(name);
      }
    });
  }

  int get total {
    return widget.cart.values.fold(
        0, (sum, item) => sum + ((item['price'] * item['qty']) as int));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ตะกร้าสินค้า"),
      ),
      body: ListView(
        padding: EdgeInsets.all(8),
        children: [
          ...widget.cart.entries.map((entry) {
            String name = entry.key;
            int price = entry.value['price'];
            int qty = entry.value['qty'];
            String image = entry.value['image'];

            return Card(
              child: ListTile(
                leading: Image.asset(
                  image,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
                title: Text(name),
                subtitle: Text("฿$price x $qty = ฿${price * qty}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.remove_circle_outline, color: Colors.red),
                      onPressed: () => subQty(name),
                    ),
                    Text("$qty"),
                    IconButton(
                      icon: Icon(Icons.add_circle_outline, color: Colors.green),
                      onPressed: () => addQty(name),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
          Divider(),
          Card(
            child: ListTile(
              title: Text("รวมทั้งหมด"),
              trailing: Text("฿$total"),
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              if (total > 0) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        CheckoutPage(total: total, cart: widget.cart),
                  ),
                );
              }
            },
            child: Text("ชำระเงิน"),
          ),
        ],
      ),
    );
  }
}
