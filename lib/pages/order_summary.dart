import 'package:court_booking/pages/payment_method.dart';
import 'package:court_booking/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});
  
  get edgeInsets => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Order summary",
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
        padding: EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 15
        ),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Futsal Court A", 
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                  ),

                  SizedBox(height: 5,),
                  Text("Indoor - Air Conditioned", 
                  style: GoogleFonts.poppins(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                  ),
                  SizedBox(height: 15,),

                  Row(
                    children: [
                      Icon(Icons.date_range_rounded),
                      SizedBox(width: 5,),
                        Text("Date", style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Spacer(),
                      Text("Today, Apr 30",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),  
                      ),
                    ],
                  ),
                  SizedBox(
                      height: 20,
                      child: Center(
                        child: Divider(
                          thickness: 1.5,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    Row(
                    children: [
                      Icon(Icons.hourglass_bottom_rounded),
                      SizedBox(width: 5,),
                        Text("Duration", style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Spacer(),
                      Text("2 hours",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(
                      height: 20,
                      child: Center(
                        child: Divider(
                          thickness: 1.5,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    Row(
                    children: [
                      Icon(Icons.discount_rounded),
                      SizedBox(width: 5,),
                        Text("Prices per hour", style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Spacer(),
                      Text("Rp 50.000",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40,),

                  Row(
                    children: [
                      Text("Subtotal (2 hours)",
                        style: GoogleFonts.poppins(
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Spacer(),
                      Text("Rp 50.000",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10,),

                  Row(
                    children: [
                      Text("Service fee",
                        style: GoogleFonts.poppins(
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Spacer(),
                      Text("Rp 5.000",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20,),

                  Row(
                    children: [
                      Text("Total",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Spacer(),
                      Text("Rp 55.000",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Booking Policy",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 5,),
                        Text("Free cancellation available for the booking anytime you want before one day after the court booking. ",
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                    ),
                ],
              ),
            ),
            Spacer(),
            CustomButton(
              textButton: "Choose payment method", 
              onPressedButton: (){
                Navigator.push(context,
                MaterialPageRoute(builder: (context) => PaymentMethod(),)
                );
              }
              ),
          ],
        ),
        ),
    );
  }
}