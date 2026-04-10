
import 'package:tflite_v2/tflite_v2.dart';

class TfliteService {
  // دالة تحميل الموديل في الذاكرة
  static Future<String?> loadModel() async {
    return await Tflite.loadModel(
      model: "assets/models/Face_model125.tflite",
      labels: "assets/models/labels.txt",
    );
  }

  // دالة تشخيص الصورة
  static Future<List?> classifyImage(String imagePath) async {
    var output = await Tflite.runModelOnImage(
      path: imagePath,
      numResults: 2, // بناءً على بحثك (Benign vs Malignant)
      threshold: 0.5,
      imageMean: 127.5,
      imageStd: 127.5,
    );
    return output;
  }

  // إغلاق الموديل عند الانتهاء لتوفير الرام
  static void dispose() {
    Tflite.close();
  }
}