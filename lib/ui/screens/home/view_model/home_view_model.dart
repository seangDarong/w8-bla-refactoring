import 'package:blabla/model/ride_pref/ride_pref.dart';
import 'package:blabla/ui/states/ride_preference_state.dart';
import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier{
  final RidePreferenceState preferenceState;
  List<RidePreference>? _preferenceHistory;
  HomeViewModel({required this.preferenceState}) {
    preferenceState.addListener(notifyListeners);
    init();
  }

  RidePreference? get selectedPreference => preferenceState.selectedPreference;
  List<RidePreference> get preferenceHistory => _preferenceHistory == null ? [] : preferenceState.preferenceHistory;

  @override
  void dispose() {
    preferenceState.removeListener(notifyListeners);
    super.dispose();
  }

  void init (){
    _preferenceHistory = preferenceHistory;
    notifyListeners();
  }

void selectPreference(RidePreference preference){
  preferenceState.selectPreference(preference);
}
}