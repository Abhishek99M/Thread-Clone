import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:thread_clone/routes/route_names.dart';
import 'package:thread_clone/services/storage_service.dart';
import 'package:thread_clone/services/supabase_service.dart';
import 'package:thread_clone/utils/helper.dart';
import 'package:thread_clone/utils/storage_keys.dart';

class AuthController extends GetxController {
  final registerLoading = false.obs;
  final loginLoading = false.obs;
  Future<void> register(String name, String email, String password) async {
    try {
      registerLoading.value = true;
      final AuthResponse data = await SupabaseService.client.auth.signUp(
        email: email,
        password: password,
        data: {'name': name},
      );
      registerLoading.value = false;
      if (data.user != null) {
        StorageService.session.write(
          StorageKeys.userSessiona,
          data.session?.toJson(),
        );
        Get.offAllNamed(RouteNames.home);
      } else {
        showSnackBar("Error", "Something went wrong");
      }
    } on AuthApiException catch (error) {
      registerLoading.value = false;
      showSnackBar("Error", error.message);
    }
  }

  // Login user
  Future<void> login(String email, String password) async {
    try {
      loginLoading.value = true;
      final AuthResponse response = await SupabaseService.client.auth
          .signInWithPassword(email: email, password: password);
      loginLoading.value = false;
      if (response.user != null) {
        StorageService.session.write(
          StorageKeys.userSessiona,
          response.session!.toJson(),
        );
        Get.offAllNamed(RouteNames.home);
      }
    } on AuthException catch (error) {
      loginLoading.value = false;
      showSnackBar("Error", error.message);
    } catch (error) {
      loginLoading.value = false;
      showSnackBar("Error", "Something went wrong.please try again.");
    }
  }
}
