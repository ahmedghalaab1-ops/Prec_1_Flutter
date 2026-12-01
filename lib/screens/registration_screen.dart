// screens/registration_screen.dart
import 'package:flutter/material.dart';

import '../models/user.dart';
import '../services/api_service.dart';
import '../widgets/custom_text_field.dart';
import 'login_screen.dart';

class RegistrationScreen extends StatefulWidget{
  const RegistrationScreen({super.key});

  @override
  State<StatefulWidget> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen>{
  final ApiService apiService = ApiService();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController departmentController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  bool isLoading = false;

  Future<void> registerUser() async{
    if(usernameController.text.isEmpty||
    emailController.text.isEmpty||
    departmentController.text.isEmpty||
    titleController.text.isEmpty||
    ageController.text.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all fields')
        ),
      );
      return;
    }
    
    final User user = User(
      username: usernameController.text,
      email: emailController.text, 
      department: departmentController.text,
      title: titleController.text,
      password: passwordController.text,
      age: int.parse(ageController.text),
    );

    setState(() {
      isLoading = true;
    });

    try {
      final bool success = await apiService.register(user);

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Registration successful'),
          ),
        );

        Navigator.pushReplacement(
          context, 
          MaterialPageRoute(
            builder: (context) => LoginScreen(),
          ),
        );
      }else{
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Registration Failed')
          )
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
        ),
      );
    }finally{
      setState(() {
        isLoading = false;
      });
    }
  }

  @override 
  void dispose(){
    usernameController.dispose();
    emailController.dispose();
    departmentController.dispose();
    titleController.dispose();
    passwordController.dispose();
    ageController.dispose();
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              'Create Account ',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold
              ),
            ),

            const SizedBox(height: 30),

            CustomTextField(
              controller: usernameController, 
              label: 'username'
            ),

            const SizedBox(height: 15),

            CustomTextField(
              controller: emailController, 
              label: 'email'
            ),

            const SizedBox(height: 15),

            CustomTextField(
              controller: departmentController, 
              label: 'department'
            ),

            const SizedBox(height: 15),

            CustomTextField(
              controller: titleController, 
              label: 'title'
            ),

            const SizedBox(height: 15),

            CustomTextField(
              controller: passwordController, 
              label: 'password',
              obscureText: true,
            ),

            const SizedBox(height: 15),

            CustomTextField(
              controller: ageController, 
              label: 'age',
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading? null : registerUser, 
                child: isLoading 
                  ? const CircularProgressIndicator()
                  : const Text('Register'),
              ),
            ),

            const SizedBox(height: 15),

            TextButton(
              onPressed: (){
                Navigator.pushReplacement(
                  context, 
                  MaterialPageRoute(
                    builder: (context) => LoginScreen(),
                  )
                );
              }, 
              child: const Text(
                'Already have an account? Login',
              ),
            ),
          ],
        ),
      ),
    );
  }
}