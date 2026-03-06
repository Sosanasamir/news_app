import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c17_online/core/theming/base_colors.dart';
import 'package:news_c17_online/core/theming/dark_colors.dart';
import 'package:news_c17_online/core/theming/light_colors.dart';

@injectable
class ThemingCubit extends Cubit<BaseColors> {
  ThemingCubit() : super(LightColors());

  static ThemingCubit get(context) =>
      BlocProvider.of(context);

  void changeTheming() {
    if (state is LightColors) {
      emit(DarkColors());
    } else {
      emit(LightColors());
    }
  }
}