import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login_bloc.dart';
import '../../../home/presentation/pages/home_page.dart';

class LoginPage extends StatelessWidget {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: BlocConsumer<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => HomePage()),
            );
          } else if (state is LoginFailure) {
            
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _emailController,
                  onChanged: (value) =>
                      context.read<LoginBloc>().add(LoginEmailChanged(value)),
                  decoration: InputDecoration(
                    labelText: "Email",
                    errorText: state.isEmailValid ? null : "Invalid email",
                  ),
                ),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  onChanged: (value) => context
                      .read<LoginBloc>()
                      .add(LoginPasswordChanged(value)),
                  decoration: InputDecoration(
                    labelText: "Password",
                    errorText:
                        state.isPasswordValid ? null : "Invalid password",
                  ),
                ),
                SizedBox(height: 20),
                state is LoginLoading
                    ? CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed: () {
                          context.read<LoginBloc>().add(LoginSubmitted());
                        },
                        child: Text("Submit"),
                      ),
              ],
            ),
          );
        },
      ),
    );
  }
}
