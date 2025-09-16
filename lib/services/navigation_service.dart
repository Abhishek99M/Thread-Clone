import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:thread_clone/views/home/home_page.dart';
import 'package:thread_clone/views/notification/notification.dart';
import 'package:thread_clone/views/profile/profile.dart';
import 'package:thread_clone/views/search/search.dart';
import 'package:thread_clone/views/thread/add_thread.dart';

class NavigationService extends GetxService {
  var currentIndex = 0.obs;
  var previousIndex = 0.obs;

  // all pages
  List<Widget> pages() {
    return [
      const HomePage(),
      const Search(),
      const AddThread(),
      const Notifications(),
      const Profile(),

    ];
  }
  // change page
  void updateIndex(int index) {
    previousIndex.value = currentIndex.value;
    currentIndex.value = index;
  }
}
