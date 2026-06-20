import 'package:court_booking/pages/home_page.dart';
import 'package:court_booking/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WalletPayment extends StatelessWidget {
  const WalletPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey
                ),
                child: Center(
                  child: Icon(Icons.check_outlined, size: 28),
                ),
              ),

              SizedBox(height: 20,),
              Text("Booking Successful",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 20,
              ),
              ),

              Text("Your court has been reserved successfully",
              style: GoogleFonts.poppins(
                color: Colors.grey.shade500,
              ),
              ),

              SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  Text("Booking Details", 
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                  ),

                  SizedBox(height: 15,),
                  Row(
                    children: [
                      Text("Court Name", style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Spacer(),
                      Text("Basketball Court A",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text("Date", style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Spacer(),
                      Text("Dec 15",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10,),

                  Row(
                    children: [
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


                  SizedBox(height: 10,),

                  Row(
                    children: [
                      Text("Payment Method", style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Spacer(),
                      Text("Cash Payment",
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
                      Text("Total Price",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Spacer(),
                      Text("Rp 105.000",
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

              Spacer(),
              CustomButton(
                textButton: "Download Receipt", 
                onPressedButton: (){
                  // Navigator.push(context,
                  // MaterialPageRoute(builder: (context) => PaymentMethod(),)
                  // );
                }
                ),

                SizedBox(height: 10,),

                CustomButton(
                textButton: "Back to Home", 
                onPressedButton: (){
                  Navigator.push(context,
                  MaterialPageRoute(builder: (context) => HomePage(),)
                  );
                }
                ),

                SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}