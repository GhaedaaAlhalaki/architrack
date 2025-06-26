import 'package:architrack/controller/controller_build.dart';
import 'package:architrack/controller/controller_build2.dart';
import 'package:get/get.dart';


class PriceController extends GetxController {
  final BuildingDetailsController residentialController = Get.find();
  final NonResidentialDetailsController nonResidentialController = Get.find();

  var totalPrice = 0.0.obs;

  @override
  void onInit() {
    super.onInit();

    // جمع كل Rx في قائمة واحدة لتتبعها بـ everAll
    final List<RxInterface> rxList = [
      ...residentialController.roomCounts.values,
      ...residentialController.selectedRooms.values,
      residentialController.ceilingHeightType,
      residentialController.customHeight,
      ...nonResidentialController.roomCounts.values,
      ...nonResidentialController.selectedFeatures.values,
      nonResidentialController.ceilingHeightType,
      nonResidentialController.customHeight,
    ];

    everAll(rxList, (_) => calculatePrice());
  }

  void calculatePrice() {
    double price = 0.0;

    // حساب السعر للسكني
    residentialController.roomCounts.forEach((key, count) {
      price += count.value * getPriceForRoom(key);
    });
    residentialController.selectedRooms.forEach((key, selected) {
      if (selected.value) price += getPriceForFeature(key);
    });
    price += getCeilingHeightPrice(residentialController.ceilingHeightType.value, residentialController.customHeight.value);

    // حساب السعر لغير السكني
    nonResidentialController.roomCounts.forEach((key, count) {
      price += count.value * getPriceForRoom(key);
    });
    nonResidentialController.selectedFeatures.forEach((key, selected) {
      if (selected.value) price += getPriceForFeature(key);
    });
    price += getCeilingHeightPrice(nonResidentialController.ceilingHeightType.value, nonResidentialController.customHeight.value);

    totalPrice.value = price;
  }

  double getPriceForRoom(String roomName) {
    // حط الأسعار لكل نوع غرفة حسب متطلباتك
    switch (roomName) {
      case 'غرفة نوم':
        return 1000;
      case 'دورة مياه':
        return 500;
      case 'صالة':
        return 800;
      case 'مطبخ':
        return 1200;
      case 'غرف إدارية':
        return 1500;
      case 'غرف صيانة':
        return 900;
      default:
        return 700; // سعر افتراضي
    }
  }

  double getPriceForFeature(String featureName) {
    // أسعار الإضافات الخاصة والأنظمة الذكية
    switch (featureName) {
      case 'مجلس رجال':
      case 'مجلس نساء':
        return 2000;
      case 'غرفة ألعاب':
        return 1500;
      case 'غرفة سينما':
        return 1800;
      case 'غرفة غسيل':
        return 700;
      case 'غرفة خادمة':
        return 1200;
      case 'كاميرات مراقبة':
        return 1000;
      case 'نظام صوتي داخلي':
        return 900;
      case 'تدفئة':
        return 1100;
      case 'غرفة للموظفين':
        return 1400;
      default:
        return 500;
    }
  }

  double getCeilingHeightPrice(String type, String customHeight) {
    switch (type) {
      case 'عادي':
        return 0;
      case 'مرتفع':
        return 2000;
      case 'مخصص':
        double height = double.tryParse(customHeight) ?? 0;
        return height * 1000; // سعر افتراضي حسب الارتفاع المخصص
      default:
        return 0;
    }
  }
}
