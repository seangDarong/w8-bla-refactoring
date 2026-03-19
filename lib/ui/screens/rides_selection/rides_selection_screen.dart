import 'package:blabla/data/repositories/ride/ride_repository.dart';
import 'package:blabla/ui/screens/rides_selection/view_model/rides_selection_view_model.dart';
import 'package:blabla/ui/screens/rides_selection/widgets/rides_selection_content.dart';
import 'package:blabla/ui/states/ride_preference_state.dart';
import 'package:blabla/ui/widgets/pickers/location/bla_ride_preference_modal.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../model/ride_pref/ride_pref.dart';
import '../../../utils/animations_util.dart' show AnimationUtils;


///
///  The Ride Selection screen allows user to select a ride, once ride preferences have been defined.
///  The screen also allow user to:
///   -  re-define the ride preferences
///   -  activate some filters.
///
class RidesSelectionScreen extends StatelessWidget {
  const RidesSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => RidesSelectionViewModel(preferenceState: context.read<RidePreferenceState>(), rideRepository: context.read<RideRepository>(),
      ),
      child: Builder(
        builder: (context) {
          final viewModel = context.watch<RidesSelectionViewModel>();
          return RidesSelectionContent(
            viewModel: viewModel,
            onBackTap: () => Navigator.pop(context),
            onFilterPressed: () {} ,
            onPreferencePressed: ()  =>  _onPreferencePressed(context,viewModel)
            );
        }
        ),
      );
  }

  void _onPreferencePressed(
    BuildContext context,
    RidesSelectionViewModel viewModel
  ) async {
    // 1 - Navigate to the rides preference picker
    RidePreference? newPreference = await Navigator.of(context)
        .push<RidePreference>(
          AnimationUtils.createRightToLeftRoute(
            RidePreferenceModal(initialPreference: viewModel.ridePreference),
          ),
        );

    if (newPreference != null) {
      // 2 - Ask the service to update the current preference
      viewModel.selectPreference(newPreference);
    }
  }
  }
