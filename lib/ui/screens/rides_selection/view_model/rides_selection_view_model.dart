import 'package:blabla/data/repositories/ride/ride_repository.dart';
import 'package:blabla/model/ride/ride.dart';
import 'package:blabla/model/ride_pref/ride_pref.dart';
import 'package:blabla/ui/states/ride_preference_state.dart';
import 'package:flutter/material.dart';

class RidesSelectionViewModel extends ChangeNotifier {
  final RidePreferenceState preferenceState;
  final RideRepository rideRepository;

  RidesSelectionViewModel ({required this.preferenceState, required this.rideRepository}){
    preferenceState.addListener(_onPreferenceChanged);
    _loadRides();
  }

  RidePreference? get ridePreference => preferenceState.selectedPreference;
  List<Ride> _matchingRide =[];

  void _onPreferenceChanged () {
    _loadRides();
  }

  Future<void> _loadRides () async {
    final pref = preferenceState.selectedPreference;
    if (pref != null) {
      _matchingRide = await rideRepository.ridesFor(pref);
    }
    notifyListeners();
  }

  List<Ride> get matchingRide => _matchingRide;

  void selectPreference(RidePreference preference) {
    preferenceState.selectPreference(preference);
  }

@override  
void dispose () {
  preferenceState.removeListener(_onPreferenceChanged);
  super.dispose();
}

}