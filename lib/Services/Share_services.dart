import 'dart:developer';
import 'dart:io';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:http/http.dart' as http;


class ShareService extends GetxController{
  Future<void> shareData(String text, String title, String url, String img) async {
    final response = await http.get(Uri.parse(img));
    final bytes = response.bodyBytes;

    final directory = await getTemporaryDirectory();
    final imagePath = '${directory.path}/shared_image1.png';

    final file = File(imagePath);
    await file.writeAsBytes(bytes);

    final params = ShareParams(
        title: title, text: "$text :  $url", files: [XFile(file.path)]);
    final result = await SharePlus.instance.share(params);

    if (result.status == ShareResultStatus.success) {
      log('Thank you for sharing the picture!');
    }
  }
}
