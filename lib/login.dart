import 'package:flutter/material.dart';
import 'styles/colors.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Ganti SizedBox(child: Container(...)) dengan:
      body: SizedBox.expand(
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(color: poscoBlue),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 250,
                height: 50,
                child: Image.asset(
                  'assets/images/logo_white.png',
                  alignment: AlignmentGeometry.centerLeft,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 50,
                width: 250,
                child: TextFormField(
                  decoration: InputDecoration(
                    labelText: "Employee ID",
                    hintText: "Input Your Employee ID..",
                    labelStyle: TextStyle(color: poscoWhite),
                    hintStyle: TextStyle(color: poscoWhite.withOpacity(0.6)),
                
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: poscoWhite),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: poscoWhite, width: 2),
                    ),
                  ),
                ),
              ),
            
              SizedBox(height: 20),
              SizedBox(
                height: 50,
                width: 250,
                child: TextFormField(
                  decoration: InputDecoration(
                    labelText: "Password",
                    hintText: "Input Your Password..",
                    labelStyle: TextStyle(color: poscoWhite),
                    hintStyle: TextStyle(color: poscoWhite.withOpacity(0.6)),
                
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: poscoWhite),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: poscoWhite, width: 2),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 40,
                width: 250,
                child: InkWell(
                  onTap: () {
                    //masukkan function Login
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: poscoOrange),
                    child: Text(
                      'LOGIN',
                      style: TextStyle(
                        color: poscoWhite,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 40,
                width: 250,
                child: InkWell(
                  onTap: () {
                    //masukkan function Login
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: poscoLightBlue),
                    child: Text(
                      'RESET PASSWORD',
                      style: TextStyle(
                        color: poscoWhite,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 100,),
              

              Text('PDX 2025',
              style: TextStyle(
                        color: poscoWhite,
                        fontWeight: FontWeight.bold,
                      ),)
            ],
          ),
        ),
      ),
    );
  }
}
