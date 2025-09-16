import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:thread_clone/controllers/auth_controller.dart';
import 'package:thread_clone/routes/route_names.dart';
import 'package:thread_clone/widets/auth_input.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController(text: "",);
  final TextEditingController emailController = TextEditingController(text: "",);
  final TextEditingController passwordController = TextEditingController(text: "",);
  final TextEditingController cpasswordController = TextEditingController(text: "",);
  final AuthController controller = Get.put(AuthController());

  // submit method
  void submit() {
    //showSnackBar("Success", "Hey there, you have registered successfully.");
    if(_form.currentState!.validate()){
      controller.register(nameController.text, emailController.text, passwordController.text);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(10.0),
            child: Form(
              key: _form,
              child: Column(
                children: [
                  Image.asset("assets/images/logo.png", width: 60, height: 60),
                  const Align(
                    alignment: Alignment.topLeft,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Register",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("Welcome back! Please Sign Up to your account"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  AuthInput(
                    label: "Name",
                    hintText: "Enter your Name",
                    controller: nameController,
                    validatorCallback: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                      FormBuilderValidators.minLength(3),
                      FormBuilderValidators.maxLength(50),
                    ]),   
                  ),
                  const SizedBox(height: 20),
                  AuthInput(
                    label: "Email",
                    hintText: "Enter your email",
                    controller: emailController,
                    validatorCallback: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                      FormBuilderValidators.email(),
                      
                    ]), 
                  ),
                  const SizedBox(height: 20),
                  AuthInput(
                    label: "Password",
                    hintText: "Enter your password",
                    isPasswordField: true,
                    controller: passwordController,
                    validatorCallback: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                      FormBuilderValidators.password(),
                      FormBuilderValidators.minLength(6),
                      FormBuilderValidators.maxLength(50),
                    ]),
                  ),
                  const SizedBox(height: 20),
                  AuthInput(
                    label: "Confirm Password",
                    hintText: "Enter your confirm password",
                    isPasswordField: true,
                    controller: cpasswordController,
                    validatorCallback: (arg) {
                      if (passwordController.text != arg) {
                        return "Confirm password not matched.";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  Obx(() => ElevatedButton(
                    onPressed: submit,
                    style: ButtonStyle(
                      minimumSize: WidgetStateProperty.all(
                        const Size.fromHeight(40),
                      ),
                    ),
                    child: Text(controller.registerLoading.value ? "Processing..." : "Submit"),
                  )),
                  const SizedBox(height: 20),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: " Login",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          // recognizer: TapGestureRecognizer()
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => Get.toNamed(RouteNames.login),
                        ),
                      ],
                      text: "Already have an account?",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
