import 'package:assignment4/bloc/theme/theme_event.dart';
import 'package:assignment4/bloc/theme/theme_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeBloc extends Bloc<ThemeEvent,ThemeState>{
  ThemeBloc():super(ThemeLight()){
    on<ToggleThemeEvent>(_toggleTheme);
  }
  void _toggleTheme(
      ToggleThemeEvent event,
      Emitter<ThemeState>emit
      ){
    if(state is ThemeLight){
      emit(ThemeDark());
    }else{
      emit(ThemeLight());
    }
  }
}