import 'package:hive/hive.dart';
import 'package:market_hub/features/auth/data/models/login_response_model.dart';
import 'package:market_hub/features/auth/data/models/register_response_model.dart';
import 'package:path_provider/path_provider.dart';

Box? myBox;

Future<Box> openHiveBox(String boxName)async{
  if(!Hive.isBoxOpen(boxName)){
    Hive.init((await getApplicationDocumentsDirectory()).path);
  }
  return await Hive.openBox(boxName);
}


void cashLoginData(LoginResponseModel loginResponse) {
  myBox!.put("token", loginResponse.data.token);
  myBox!.put("name", loginResponse.data.data.name);
  myBox!.put("email", loginResponse.data.data.email);
  myBox!.put("address", loginResponse.data.data.address);
  myBox!.put("phone", loginResponse.data.data.phone);
}


void cashRegisterData(RegisterResponseModel registerResponse) {
  myBox!.put("name", registerResponse.data!.name);
  myBox!.put("email", registerResponse.data!.email);
  myBox!.put("address", registerResponse.data!.address);
  myBox!.put("phone", registerResponse.data!.phone);
}