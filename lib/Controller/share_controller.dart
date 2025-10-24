import 'package:get/get.dart';
import 'package:meal_app_get/Services/Share_services.dart';

class ShareController extends GetxController{
  final ShareService _shareService = ShareService();

  void shareDetails(String text, String title, String url, String img) async{
    _shareService.shareData(text, title, url, img);
  }
}