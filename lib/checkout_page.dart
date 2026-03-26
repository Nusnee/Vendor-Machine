import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:qr_flutter/qr_flutter.dart'; 

class CheckoutPage extends StatefulWidget {
  final int total;
  final Map<String, dynamic> cart;

  const CheckoutPage({super.key, required this.total, required this.cart});

  @override
  _CheckoutPageState createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String paymentMethod = "";
  int paidAmount = 0;

  Map<int, Map<String, dynamic>> cashOptions = {
    1000: {'icon': FontAwesomeIcons.moneyBillWave, 'color': Color(0xFF6D4C41)},
    500: {'icon': FontAwesomeIcons.moneyBillAlt, 'color': Color(0xFF5E35B1)},
    100: {'icon': FontAwesomeIcons.moneyBill, 'color': Color(0xFFC62828)},
    50: {'icon': FontAwesomeIcons.moneyBillWave, 'color': Color(0xFF42A5F5)},
    20: {'icon': FontAwesomeIcons.moneyBill, 'color': Color(0xFF66BB6A)},
    10: {'icon': FontAwesomeIcons.coins, 'color': Color(0xFFE65100)},
    5: {'icon': FontAwesomeIcons.coins, 'color': Color(0xFF757575)},
    2: {'icon': FontAwesomeIcons.coins, 'color': Color(0xFF00ACC1)},
    1: {'icon': FontAwesomeIcons.coins, 'color': Color(0xFFEF5350)},
  };

  void addCash(int value) {
    setState(() {
      paidAmount += value;
    });
  }

  void showSuccessDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("สำเร็จ"),
        content: Text("การชำระเงินเสร็จสิ้น ✅"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("ปิด"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int change = paidAmount - widget.total;

    return Scaffold(
      appBar: AppBar(
        title: Text("ชำระเงิน"),
      ),
      body: Container(
        color: Color(0xFFFCE4EC),
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            Card(
              color: Color(0xFFF8BBD0),
              child: ListTile(
                title: Text("ยอดรวม"),
                trailing: Text("฿${widget.total}"),
              ),
            ),
            SizedBox(height: 16),
            Text("เลือกวิธีชำระเงิน:", style: TextStyle(fontSize: 16)),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() => paymentMethod = "QR");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: paymentMethod == "QR"
                          ? Color(0xFFEC407A)
                          : Color(0xFFF06292),
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 50),
                    ),
                    child: Text("QR Code"),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() => paymentMethod = "Cash");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: paymentMethod == "Cash"
                          ? Color(0xFFEC407A)
                          : Color(0xFFF06292),
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 50),
                    ),
                    child: Text("เงินสด"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            // ถ้าเลือก QR Code
            if (paymentMethod == "QR") ...[ 
              Center(
                child: Column(
                  children: [
                    Text(
                      "สแกน QR Code เพื่อชำระเงิน",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 20),
                    QrImageView(
                      data:
                          "PAYMENT:${widget.total}\nITEMS:${widget.cart.keys.join(", ")}",
                      version: QrVersions.auto,
                      size: 200.0,
                      backgroundColor: Colors.white,
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: showSuccessDialog,
                      child: Text("ยืนยันการชำระเงิน"),
                    ),
                  ],
                ),
              ),
            ]

            // ถ้าเลือกเงินสด
            else if (paymentMethod == "Cash") ...[
              Text("ยอดที่ต้องชำระ: ฿${widget.total}"),
              SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: cashOptions.entries.map((entry) {
                  int cashValue = entry.key;
                  IconData iconData = entry.value['icon'];
                  Color buttonColor = entry.value['color'];

                  return SizedBox(
                    width: 100,
                    child: ElevatedButton.icon(
                      onPressed: () => addCash(cashValue),
                      icon: FaIcon(iconData, size: 14),
                      label: Text(
                        "฿$cashValue",
                        style: TextStyle(fontSize: 14),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: buttonColor,
                        foregroundColor: Colors.white,
                        padding:
                            EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 10),
              Text("ยอดที่ใส่แล้ว: ฿$paidAmount"),
              if (paidAmount >= widget.total) ...[
                Text("เงินทอน: ฿$change"),
                ElevatedButton(
                  onPressed: showSuccessDialog,
                  child: Text("ยืนยันการชำระเงิน"),
                )
              ] else
                Text("⚠️ กรุณาใส่เงินให้ครบ"),
            ]
          ],
        ),
      ),
    );
  }
}
