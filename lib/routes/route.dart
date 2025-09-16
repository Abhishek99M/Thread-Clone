import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:thread_clone/routes/route_names.dart';
import 'package:thread_clone/views/auth/login.dart';
import 'package:thread_clone/views/auth/register.dart';
import 'package:thread_clone/views/home.dart';
import 'package:thread_clone/views/profile/edit_profile.dart';

class Routes {
  static final pages = [
    GetPage(name: RouteNames.home, page: () => Home()),
    GetPage(
      name: RouteNames.login,
      page: () => Login(),
      transition: Transition.fade,
    ),
    GetPage(
      name: RouteNames.register,
      page: () => Register(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: RouteNames.editProfile,
      page: () => EditProfile(),
      transition: Transition.leftToRight,
    ),
  ];
}
