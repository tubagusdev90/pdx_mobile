import 'package:flutter/material.dart';
import '../widgets/approve.dart';
import '../widgets/icontext.dart';
import 'styles/colors.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
   int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              SizedBox(height: 50,
              child:Image.asset(  
                'assets/images/logo.png',
                alignment: Alignment.centerLeft,
                fit: BoxFit.contain,
              ),
              ),
              SizedBox(height: 20),
              
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: 
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsetsGeometry.all(16),
                        child: Column(
                          children: [
                            IconText(icon: Icons.airplane_ticket_rounded, text: "Used"),
                            Text('6',
                            style: TextStyle(fontSize: 30,color: poscoLightBlue),)

                          ],
                        ),
                      ),
                      SizedBox(width: 20, child: VerticalDivider(color: Colors.grey, thickness: 1.0, indent: 10, endIndent: 10,)),
                      Padding(
                        padding: EdgeInsetsGeometry.all(16),
                        child: Column(
                          //crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            IconText(icon: Icons.calendar_month_rounded, text: "Remains"),
                            Text('7',
                            style: TextStyle(fontSize: 30, color:poscoLightBlue ),)

                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20,),
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: 
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      ApproveStatus(label: 'Section\nLeader'),
                      ApproveStatus(label: 'Supervisor'),
                      ApproveStatus(label: 'Assistant\nManager'),
                      ApproveStatus(label: 'Team\nManager'),
                      ApproveStatus(label: 'Team\nLeader'),
                      ApproveStatus(label: 'Department\nManager'),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                
              SizedBox(height: 20),
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              SizedBox(height: 20),
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              SizedBox(height: 20),
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              SizedBox(height: 20),
              Container(
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ],
          ),
          
        ),
        
      ),
      bottomNavigationBar: SizedBox(
        height: 70,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Bar dasar
            Positioned.fill(
              child: Container(
                color: poscoBlue,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // menu kiri
                    IconButton(
                      icon: Icon(
                        Icons.home,
                        size: 28,
                        color: _currentIndex == 0 ? poscoLightBlue : poscoLightGray,
                      ),
                      onPressed: () {
                        setState(() => _currentIndex = 0);
                      },
                    ),
                    const SizedBox(width: 60), // space untuk tombol bulat tengah
                    // menu kanan
                    IconButton(
                      icon: Icon(
                        Icons.person,
                        size: 28,
                        color: _currentIndex == 0 ? poscoLightBlue : poscoLightGray,
                      ),
                      onPressed: () {
                        setState(() => _currentIndex = 2);
                      },
                    ),
                  ],
                ),
              ),
            ),

            // Tombol bulat melayang di tengah
            Positioned(
              top: -20, // negatif = naik ke atas bar (efek melayang)
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    setState(() => _currentIndex = 1);
                  },
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: poscoOrange,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 8,
                          spreadRadius: 1,
                          offset: const Offset(0, 4),
                          color: Colors.black.withOpacity(0.2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
