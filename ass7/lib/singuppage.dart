import 'package:ass7/input_text_field.dart';
import 'package:ass7/loginpage.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          'SIGN UP PAGE',
          style: TextStyle(
            color: Colors.black,
            fontSize: 25,
            fontWeight: FontWeight.w200,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            MyTextField(text: "Email", textInputType: TextInputType.emailAddress, obscureText: false),
            SizedBox(height: 10,),
            MyTextField(text: "Password", textInputType: TextInputType.text, obscureText: true),
            SizedBox(height: 10,),
            MyTextField(text: "Confirm Password", textInputType: TextInputType.text, obscureText: true),

            SizedBox(height: 40,),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedSuperellipseBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                
              ),
              onPressed: () {
                
              }, 
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 7),
                child: Text(
                  'SIGN UP',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    
                  ),
                ),
              ),
            ),


            SizedBox(height: 50,),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Have an account? '),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context, MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                  child: Text(
                    'LOGIN',
                    style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }
}

