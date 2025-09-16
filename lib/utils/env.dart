import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static final String supabaseurl = dotenv.env["SUPABASE_URL"]!;
  static final String supabasekey = dotenv.env["SUPABASE_KEY"]!;
}