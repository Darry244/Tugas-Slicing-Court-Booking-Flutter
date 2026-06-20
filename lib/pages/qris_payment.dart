import 'package:court_booking/pages/wallet_payment.dart';
import 'package:court_booking/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QrisPayment extends StatelessWidget {
  const QrisPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "QRIS Payment",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            ),
          ),
          // automaticallyImplyLeading: false,
          centerTitle: true,
          elevation: 2, //ketebalan garis atas
          shadowColor: Colors.black,
          surfaceTintColor: Colors.white, // Warna scroll
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 25),
        child: Center(
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Payment Amount",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
              ),
              Text("Rp 125.000",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
              ),

              SizedBox(height: 25,),
              Image(image: AssetImage('images/qr.png'),
              width: 150,
              height: 150,
              ),

              SizedBox(height: 18,),
              Text("Scan to pay",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
              ),
              ),
              SizedBox(height: 5,),
              Text("Point your camera at the QR-code",
              style: GoogleFonts.poppins(
                color: Colors.grey,
              ),
              ),

              SizedBox(height: 5,),
              Text("Open your mobile banking or e-wallet app and scan the QR code above to complete your payment",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: Colors.grey.shade400,
              ),
              ),

              SizedBox(height: 15),
              CustomButton(textButton: "I Have Paid", onPressedButton: (){
                Navigator.push(context, 
                MaterialPageRoute(builder: (context) => WalletPayment()),
                );
              }),
            ],
          )
        ),
        ),
    );
  }
}