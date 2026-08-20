import 'package:assignment4/bloc/theme/theme_bloc.dart';
import 'package:assignment4/bloc/theme/theme_state.dart';
import 'package:assignment4/bloc/transaction_bloc.dart';
import 'package:assignment4/repository/transaction_repository.dart';
import 'package:assignment4/screens/dashboard_screen.dart';
import 'package:assignment4/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main(){
  runApp(
    const MyApp()
  );
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return MultiBlocProvider(providers: [
      BlocProvider(create: (_)=>ThemeBloc(),),
      BlocProvider(create: (_)=>TransactionBloc(TransactionRepository(),),),
    ], child: BlocBuilder<ThemeBloc,ThemeState>(builder: (context,state){
      return MaterialApp(
        debugShowCheckedModeBanner: false,

        title: "FinTech Dashboard",

        theme: AppTheme.lightTheme,

        darkTheme: AppTheme.darkTheme,

        themeMode: state is ThemeDark
            ? ThemeMode.dark
            : ThemeMode.light,

        home: const DashboardScreen(),
      );
    }));
  }
}