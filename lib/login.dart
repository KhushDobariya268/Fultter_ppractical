import 'package:flutter/material.dart';
import 'package:flutter_practicals/login.dart';
import 'package:flutter_practicals/stopwatch/stopwatch.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool loggedIn = false;
  String name = '';
  String email ='';
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  // Radio
  String gender = "Male";

  //  Checkbox
  bool isChecked =false;

  //  Dropdown
  String selectedCity = "Rajkot" ;

  // Slider
  double fees = 500;

  final topics = ["topics1","topics2"];

  DateTime selectedDate =DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Page'),
      ),
      body: Center(
        child: loggedIn ? _buildSuccess(): _buildLoginForm(),
      ),
    );
  }

  @override

  void dispose(){
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Widget _buildSuccess(){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.check,color: Colors.green,size: 100,),
        const SizedBox(height: 20,),
        Text('Hi $name',style: const TextStyle(fontSize: 24),)
      ],
    );
  }

  Widget _buildLoginForm(){
    return Form(
      key: _formkey,
      child: Padding(
        padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextFormField(
         controller: _nameController,
         decoration: const InputDecoration(labelText: 'Runner name'),
         validator:(text) =>
            text!.isEmpty ? 'Please enter your name' : null,
        ),
          const SizedBox(height: 20,),
          TextFormField(
            controller: _emailController,
            decoration: const InputDecoration(labelText: 'Email'),
            validator:(text){
              if (text!.isEmpty){
                return 'Email address cannot be empty';
              }
              final regex = RegExp('[^@]+@[^.]+..+');
              if (!regex.hasMatch(text)){
                return 'Please enter a valid email address';
              }
              return null;
            },
          ),


           Row(
             children: [
               Radio(value: gender),
               Text('Male'),
               Radio<String>(value: gender,onChanged: (value){
                 setState(() {
                   gender = value!;
                 });
               },),
               Text('Female'),
             ],
           ),

           Row(
             children: [
               Text("CheckBox"),
             ],
           ),

           Row(
             children: [
               Checkbox(value: isChecked, onChanged:(value){
                 setState(() {
                    isChecked = value!;
                 });
               }),
               Text('10th'),
             ],
           ),

          Row(
            children: [
              Checkbox(value: isChecked, onChanged:(value){
                setState(() {
                  isChecked = value!;
                });
              }),
              Text('12th'),
            ],
          ),

          Row(
            children: [
              Checkbox(value: isChecked, onChanged:(value){
                setState(() {
                  isChecked = value!;
                });
              }),
              Text('Graduate'),
            ],
          ),

          DropdownButton<String>(
              items:  [
                DropdownMenuItem(value: "Rajkot", child: Text("Rajkot")),
                DropdownMenuItem(value: "Ahmedabad", child: Text("Ahmedabad")),
                DropdownMenuItem(value: "Surat", child: Text("Surat")),
                DropdownMenuItem(value: "Baroda", child: Text("Baroda")),
              ],
              value: selectedCity,
              isExpanded: true,
              onChanged: (String? newValue) {
                setState(() {
                  selectedCity = newValue!;
                });
              }),


           SizedBox(height: 20,),
          ElevatedButton(
              onPressed: _validate,
              child: Text('Login'),
          ),

          Column(
            children: [
              Text("Fees: ₹${fees.toInt()}"),
              Slider(
                min: 100,
                max: 5000,
                value: fees,
                onChanged: (value) {
                  setState(() {
                    fees = value;
                  });
                },
              ),



            ],
          ),
        ],
      ),
      ),

    );
  }

  void _validate(){
    final form = _formkey.currentState;
    if (form != null && form.validate()){
      setState(() {
        name =  _nameController.text;
        email = _emailController.text;
        loggedIn = true;
      });
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => StopwatchExample(name: name,email: email))
    );
    }
  }
}
