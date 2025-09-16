import 'package:get_storage/get_storage.dart';
import 'package:thread_clone/utils/storage_keys.dart';

class StorageService {
  static final session = GetStorage();

  static dynamic userSessiona = session.read(StorageKeys.userSessiona);
}
