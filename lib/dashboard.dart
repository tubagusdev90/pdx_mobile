import 'package:flutter/material.dart';
import '../widgets/approve.dart';


class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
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
                SizedBox(height: 40,
                child: Row(
                  children: [
                   
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.print_rounded, color: Colors.white),
                          label: const Text(
                            'Print',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[900],
                            minimumSize: const Size(150, 30),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

              ),
              SizedBox(height: 20,),
              SizedBox(
                height: 80,
                child: Row(
                  spacing: 10,
                  children: [
                    
                    Expanded(
                      child:
                        Column(
                          children: [
                            Container(
                              alignment: Alignment.center,
                              width: 100,
                              height: 80,
                                
                              child: Column(
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: const Icon(
                                      Icons.add_circle,
                                      color: Colors.amber,// warna ikon amber
                                      size: 40,
                                    ),
                                  ),
                                  SizedBox(height: 4,),
                                  Text("Create New",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            
                          ],
                        )
                      ),
                    Expanded(
                      child:
                        Column(
                          children: [
                            Container(
                              alignment: Alignment.center,
                              width: 200,
                              height: 80,
                              decoration: 
                                BoxDecoration(
                                  color: Colors.blue[200],
                                  borderRadius: BorderRadius.all(Radius.circular(10))
                                ),
                              child: Column(
                                children: [
                                  Text("4",
                                    style: TextStyle(
                                      fontSize: 36,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue[700],
                                    ),
                                  ),
                                  
                                  SizedBox(height: 4,),
                                  Text("Total Used",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      ),
                      Expanded(
                      child:
                        Column(
                          children: [
                            Container(
                              alignment: Alignment.center,
                              width: 200,
                              height: 80,
                              decoration: 
                                BoxDecoration(
                                  color: Colors.blue[200],
                                  borderRadius: BorderRadius.all(Radius.circular(10))
                                ),
                              child: Column(
                                children: [
                                  Text("9",
                                    style: TextStyle(
                                      fontSize: 36,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue[700],
                                    ),
                                  ),
                                  
                                  SizedBox(height: 4,),
                                  Text("Total Remain",
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      )
                  ],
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
    );
  }
}
