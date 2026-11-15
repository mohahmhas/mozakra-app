import 'package:bloc/bloc.dart';
import 'package:e_store/features/auth/domain/entities/user_entity.dart';
import 'package:equatable/equatable.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());
}
