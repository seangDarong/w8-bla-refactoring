
import 'package:blabla/data/repositories/ride_preference/ride_preference_repository.dart';
import 'package:blabla/model/ride_pref/ride_pref.dart';

class RidePreferenceRepositoryMock implements RidePreferenceRepository{
  static const int _maxAllowedSeats = 8;

  RidePreference? _selectedPreference;
  final List<RidePreference> _preferenceHistory = [];

  @override 
  RidePreference? selectedPreference () {
    return _selectedPreference;
  }

  @override 
  List<RidePreference> preferenceHistory() {
    return _preferenceHistory;
  }

  @override  
  void selectPreference(RidePreference preference) {
    if (preference == _selectedPreference){
      return;
    }
    _selectedPreference = preference;
    _preferenceHistory.add(preference);
  }
  
  @override
    int maxAllowedSeats(){
      return _maxAllowedSeats;
    }
}