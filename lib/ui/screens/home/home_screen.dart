import 'package:blabla/model/ride_pref/ride_pref.dart';
import 'package:blabla/ui/screens/home/view_model/home_view_model.dart';
import 'package:blabla/ui/screens/home/widgets/home_content.dart';
import 'package:blabla/ui/screens/rides_selection/rides_selection_screen.dart';
import 'package:blabla/ui/states/ride_preference_state.dart';
import 'package:blabla/utils/animations_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeViewModel(preferenceState: context.read<RidePreferenceState>(),
      ),
      child: Builder(
        builder: (context) {
          final modelView = context.watch<HomeViewModel>();
          return HomeContent(
            onRidePrefSelected: (pref) => _onRidePrefSelected(context, modelView, pref),
            viewModel: modelView);
        }
        ),
      );
  }
      void _onRidePrefSelected(
      BuildContext context,
      HomeViewModel viewModel,
      RidePreference pref,
    ) async {
      viewModel.selectPreference(pref);
      await Navigator.of(context)
          .push(AnimationUtils.createBottomToTopRoute(RidesSelectionScreen()));
    }
}

