import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/login/presentation/bloc/login_bloc.dart';
import 'features/login/repository/login_repository.dart';
import 'features/login/presentation/pages/login_page.dart';
import 'features/home/presentation/bloc/home_bloc.dart';
import 'features/home/repository/home_repository.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => LoginBloc(LoginRepository()),
        ),
        BlocProvider(
          create: (_) => HomeBloc(HomeRepository()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
      ),
    );
  }
}
