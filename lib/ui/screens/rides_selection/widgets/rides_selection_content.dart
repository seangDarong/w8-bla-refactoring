import 'package:blabla/model/ride/ride.dart';
import 'package:blabla/ui/screens/rides_selection/view_model/rides_selection_view_model.dart';
import 'package:blabla/ui/screens/rides_selection/widgets/rides_selection_header.dart';
import 'package:blabla/ui/screens/rides_selection/widgets/rides_selection_tile.dart';
import 'package:blabla/ui/theme/theme.dart';
import 'package:flutter/material.dart';

class RidesSelectionContent extends StatelessWidget {
  final RidesSelectionViewModel viewModel;
  final VoidCallback onBackTap;
  final VoidCallback onFilterPressed;
  final VoidCallback onPreferencePressed;
  const RidesSelectionContent({super.key, required this.viewModel, required this.onBackTap, required this.onFilterPressed, required this.onPreferencePressed});

  void onRideSelected (Ride ride) {
    
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(
          left: BlaSpacings.m, right: BlaSpacings.m, top: BlaSpacings.s),
        child: Column(
          children: [
            RideSelectionHeader(
              ridePreference: viewModel.ridePreference!,
              onBackPressed: onBackTap,
              onFilterPressed: onFilterPressed,
              onPreferencePressed: onPreferencePressed,
            ),
        
            SizedBox(height: 100),
        
            Expanded(
              child: ListView.builder(
                itemCount: viewModel.matchingRide.length,
                itemBuilder: (ctx, index) => RideSelectionTile(
                  ride: viewModel.matchingRide[index],
                  onPressed: () => onRideSelected(viewModel.matchingRide[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}