

import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:reals/view/LoginPage.dart';

import '../../main.dart';

/// Routes name to directly navigate the route by its name
class Routes {

  static String OnboardingScreen = '/OnboardingScreen';
  static String SplashScreen = '/SplashScreen';
  static String order = '/order';
  static String complaint = '/complaint';
  static String MyHomePage = '/MyHomePage';

  static String Order_services = '/Order_services';
  static String dashbord = '/dashbord';
  static String doctors = '/doctors';
  static String Doctortime_s = '/Doctortime_s';
  static String Inquiriess = '/Inquiriess';
  static String Login = '/Login';


  static String map = '/map';
  static String Orderdoctor = '/Orderdoctor';
  static String pdf = '/pdf';
  static String HomePages = '/HomePages';

}

/// Add this list variable into your GetMaterialApp as the value of getPages parameter.
/// You can get the reference to the above GetMaterialApp code.
final getPages = [



  GetPage(
    name: Routes.Login,
    page: () =>  LoginPage(),
  ),

  GetPage(
    name: Routes.HomePages,
    page: () =>  const HomePage(),
  ),


];


