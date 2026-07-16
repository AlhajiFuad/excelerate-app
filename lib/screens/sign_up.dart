import 'package:flutter/material.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Create account",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          Text("Sign up to get started with your journey"),
          SizedBox(height: 30),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              label: Text("Full Name"),
            ),
          ),
          SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              label: Text("Email"),
            ),
          ),
          SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              label: Text("Password"),
            ),
          ),
          SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              label: Text("Confirm Password"),
            ),
          ),
          SizedBox(height: 20),
          Row(),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              // color: Colors.grey,
              border: Border.all(),
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextButton(
              onPressed: () {
                print('hello');
              },
              child: Text("Create Account"),
            ),
          ),
          Center(
            child: TextButton(
              onPressed: () {},
              child: Text("Already have an account? Login in"),
            ),
          ),
        ],
      ),
    );
  }
}
