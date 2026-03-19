
import 'package:blabla/model/ride/locations.dart';
import 'package:blabla/ui/widgets/pickers/location/bla_location_picker.dart';
import 'package:blabla/utils/animations_util.dart';
import 'package:flutter/material.dart';

Future<Location?> showBlaLocationPicker(
  BuildContext context, {
    Location? initLocation,
  }) {
    return Navigator.of(context).push<Location>(
      AnimationUtils.createBottomToTopRoute(
        BlaLocationPicker(initLocation: initLocation),
        )
    );
  }