// screens/login_screen.dart
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/custom_text_field.dart';
import 'products_screen.dart';


class LoginScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>{
  final ApiService apiService = ApiService();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> LoginUser() async {
    if (usernameController.text.isEmpty
    ||passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter username and password'),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final bool success = await apiService.login(
        usernameController.text, 
        passwordController.text
      );

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Login successfully')
          ),
        );

        Navigator.pushReplacement(
          context, 
          MaterialPageRoute(
            builder: (context) => ProductsScreen(),
          )
        );
      }else{
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid username or password')
          ),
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
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 40),

            const Text(
              'Welcome Back',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

             CustomTextField(
              controller: usernameController, 
              label: 'username'
            ),

            const SizedBox(height: 15),

             CustomTextField(
              controller: passwordController, 
              label: 'Password',
              obscureText: true,
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child:  ElevatedButton(
                onPressed: isLoading? null : LoginUser, 
                child: isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Login')
              ),
            ),

            const SizedBox(height: 15),

            TextButton(
              onPressed: (){
                  Navigator.pop(context);
              }, 
              child: const Text(
                'Create a new account',
              ),
            ),
          ],
        ),
      ),
    );
  }
}