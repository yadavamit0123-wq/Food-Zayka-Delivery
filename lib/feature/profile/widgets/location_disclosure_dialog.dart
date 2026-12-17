import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:stackfood_multivendor_driver/common/widgets/custom_asset_image_widget.dart';
import 'package:stackfood_multivendor_driver/common/widgets/custom_button_widget.dart';
import 'package:stackfood_multivendor_driver/util/dimensions.dart';
import 'package:stackfood_multivendor_driver/util/images.dart';
import 'package:stackfood_multivendor_driver/util/styles.dart';

class LocationDisclosureDialog extends StatelessWidget {
  const LocationDisclosureDialog({super.key});

  static bool _isOpen = false;

  /// Returns the system permission result only after the rider taps Agree.
  /// Returns null when the rider taps No thanks, or when this dialog is already open.
  static Future<LocationPermission?> showAndRequest() async {
    if (_isOpen) {
      return null;
    }
    _isOpen = true;
    try {
      final bool? agreed = await Get.dialog<bool>(
        const LocationDisclosureDialog(),
        barrierDismissible: false,
      );
      if (agreed != true) {
        return null;
      }
      final LocationPermission permission = await Geolocator.requestPermission();
      return permission;
    } finally {
      _isOpen = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color bodyColor = Theme.of(context).textTheme.bodyLarge?.color?.withValues(alpha: 0.7) ?? Theme.of(context).hintColor;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
      child: Padding(
        padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [

              CustomAssetImageWidget(
                image: Images.locationVectorImage,
                height: 70, width: 70,
              ),
              const SizedBox(height: Dimensions.paddingSizeDefault),

              Text(
                'Location access',
                textAlign: TextAlign.center,
                style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge),
              ),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              Text(
                'Food Zayka Delivery collects your precise location to share your live location with the restaurant and the customer while you are online for a delivery.',
                textAlign: TextAlign.center,
                style: robotoRegular.copyWith(color: bodyColor),
              ),
              const SizedBox(height: Dimensions.paddingSizeSmall),

              Text(
                'Your location is collected even when the app is closed or not in use, and only while you are online.',
                textAlign: TextAlign.center,
                style: robotoRegular.copyWith(color: bodyColor),
              ),
              const SizedBox(height: Dimensions.paddingSizeLarge),

              CustomButtonWidget(
                buttonText: 'Agree',
                height: 45,
                onPressed: () => Get.back(result: true),
              ),

              TextButton(
                onPressed: () => Get.back(result: false),
                child: Text('No thanks', style: robotoMedium.copyWith(color: Theme.of(context).hintColor)),
              ),

            ]),
          ),
        ),
      );
  }
}
