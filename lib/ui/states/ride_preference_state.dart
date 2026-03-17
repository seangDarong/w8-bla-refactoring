import 'package:blabla/data/repositories/ride_preference/ride_preference_repository.dart';
import 'package:blabla/model/ride_pref/ride_pref.dart';
import 'package:flutter/material.dart';

class RidePreferenceState extends ChangeNotifier {
  RidePreferenceState({required RidePreferenceRepository repository}) : _repository = repository;

  final RidePreferenceRepository _repository;

  RidePreference? get selectedPreference => _repository.selectedPreference();
  List<RidePreference> get preferenceHistory => _repository.preferenceHistory();
  int get maxAllowedSeats => _repository.maxAllowedSeats();

  void selectPreference(RidePreference preference){
    _repository.selectPreference(preference);
    notifyListeners();
  }
}