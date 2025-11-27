import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market_hub/features/auth/data/models/register_request_model.dart';
import 'package:market_hub/features/auth/data/models/register_response_model.dart';
import 'package:market_hub/features/auth/domain/repos/auth_repo.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this.authRepo) : super(RegisterInitial());

 final AuthRepo authRepo;

 Future<void> register(RegisterRequestModel registerRequestModel)async{
   emit(RegisterLoadingState());
   var result=await authRepo.register(
       RegisterRequestModel(
           name: registerRequestModel.name,
           email: registerRequestModel.email,
           password: registerRequestModel.password,
           passwordConfirmation: registerRequestModel.passwordConfirmation,
           address: registerRequestModel.address,
           phone: registerRequestModel.phone));
   result.fold(
       (failure)=>
       emit(RegisterErrorState(failure.errMessage)),
       (registerResponse)=>
       emit(RegisterSuccessState(registerResponseModel: registerResponse))
   );
 }
}
