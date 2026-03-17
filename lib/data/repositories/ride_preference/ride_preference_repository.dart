import 'package:blabla/model/ride_pref/ride_pref.dart';

abstract class RidePreferenceRepository {
  RidePreference? selectedPreference();

  List<RidePreference> preferenceHistory();

  int maxAllowedSeats();

  void selectPreference(RidePreference preference);
}
