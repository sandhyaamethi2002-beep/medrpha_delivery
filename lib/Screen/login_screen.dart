import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../AppManager/Model/LoginM/admins_model.dart';
import '../AppManager/ViewModel/LoginVM/admins_vm.dart';
import '../AppManager/ViewModel/LoginVM/login_vm.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController userIdController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _isObscure = true;
  AdminsModel? selectedAdmin;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<AdminsViewModel>(context, listen: false).fetchAdmins();
    });
  }

  @override
  Widget build(BuildContext context) {
    final adminVM = Provider.of<AdminsViewModel>(context);
    final loginVM = Provider.of<LoginViewModel>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              /// Top Header
              Container(
                height: MediaQuery.of(context).size.height * 0.4,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFF1A5ED3),
                ),
                child: Center(
                  child: Image.asset(
                    'assets/icon/delivery_girl_icon.png',
                    height: 200,
                    width: 200,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              /// Form Section
              Padding(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Welcome to Medrpha",
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    const Text(
                      "Delivering medicine at your doorstep",
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 30),

                    /// Admin Dropdown
                    adminVM.loading
                        ? const Center(child: CircularProgressIndicator())
                        : DropdownButtonFormField<AdminsModel>(
                      value: selectedAdmin,
                      decoration: InputDecoration(
                        hintText: "Select Admin",
                        prefixIcon: const Icon(
                          Icons.admin_panel_settings_outlined,
                          color: Color(0xFF1A5ED3),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide.none),
                      ),
                      items: adminVM.admins.map((admin) {
                        return DropdownMenuItem<AdminsModel>(
                          value: admin,
                          child: Text(admin.name),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedAdmin = value;
                        });
                      },
                      validator: (value) =>
                      value == null ? "Please select admin" : null,
                    ),

                    const SizedBox(height: 20),

                    /// User ID
                    TextFormField(
                      controller: userIdController,
                      decoration: InputDecoration(
                        hintText: "Enter User ID",
                        prefixIcon: const Icon(
                          Icons.person_outline,
                          color: Color(0xFF1A5ED3),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide.none),
                      ),
                      validator: (value) =>
                      value == null || value.isEmpty ? "Please enter User ID" : null,
                    ),

                    const SizedBox(height: 20),

                    /// Password
                    TextFormField(
                      controller: passwordController,
                      obscureText: _isObscure,
                      decoration: InputDecoration(
                        hintText: "Enter Password",
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                          color: Color(0xFF1A5ED3),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isObscure ? Icons.visibility_off : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed: () => setState(() => _isObscure = !_isObscure),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide.none),
                      ),
                      validator: (value) =>
                      value == null || value.isEmpty ? "Please enter password" : null,
                    ),

                    const SizedBox(height: 40),

                    /// Continue Button
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: loginVM.loading
                            ? null
                            : () async {
                          if (_formKey.currentState!.validate()) {
                            bool success = await loginVM.login(
                              adminId: selectedAdmin!.adminId,
                              userId: userIdController.text,
                              password: passwordController.text,
                            );

                            if (success) {
                              if (!mounted) return;
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const HomeScreen(),
                                ),
                              );
                            } else {
                              if (!mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Login Failed. Please check your credentials.")),
                              );
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A5ED3),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 2,
                        ),
                        child: loginVM.loading
                            ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                            : const Text(
                          "Continue",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}