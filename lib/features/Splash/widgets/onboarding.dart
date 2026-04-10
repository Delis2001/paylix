
import 'package:flutter/material.dart';
import 'package:iris/feature/introduction/component/onboarding.dart';
import 'package:iris/feature/introduction/constant/dummy.dart';
import 'package:paylix/features/Splash/component/onboarding.dart';
class OnboardingWidget extends StatelessWidget {
  const OnboardingWidget({
    super.key,
    required this.onboardingItems,
    required this.currentIndex,
    required this.skipScreen,
  });
  final OnboardingModel onboardingItems;
  final int currentIndex;
  final void Function() skipScreen;
  final Widget 

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    double getRelativeHeight(double value) => size.height * value;
    double getRelativeWidth(double value) => size.width * value;
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          onboardingItems.image,
          fit: BoxFit.cover,
          height: double.infinity,
          width: double.infinity,
        ),

        Positioned(child: )
        Positioned(
          left: getRelativeWidth(0.03),
          right: getRelativeWidth(0.03),
          bottom: getRelativeHeight(0.04),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                currentIndex == 0
                    ? Text(
                        textAlign: TextAlign.start,
                        onboardingItems.title,
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: getRelativeWidth(0.07),
                          color: Colors.black,
                        ),
                      )
                    : Container(
                        padding: EdgeInsets.all(getRelativeWidth(0.03)),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(
                            getRelativeWidth(0.03),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              onboardingItems.title,
                              style: Theme.of(context).textTheme.titleMedium!
                                  .copyWith(
                                    fontSize: getRelativeWidth(0.04),
                                    color: Colors.black,
                                  ),
                            ),
                            SizedBox(height: getRelativeHeight(0.001)),
                            Text(
                              onboardingItems.description ?? '',
                              style: Theme.of(context).textTheme.bodyMedium!
                                  .copyWith(
                                    fontSize: getRelativeWidth(0.035),
                                    color: Colors.black,
                                  ),
                            ),
                          ],
                        ),
                      ),
                Row(
                  children: [
                    ...List.generate(
                      onboardingData.length,
                      (dotIndex) => _dot(dotIndex == currentIndex, context),
                    ),
                    Spacer(),
                    TextButton(
                      onPressed: skipScreen,
                      child: Text(
                        "Skip",
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium!.copyWith(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _dot(bool isActive, BuildContext context) {
    final size = MediaQuery.of(context).size;
    double getRelativeHeight(double value) => size.height * value;
    double getRelativeWidth(double value) => size.width * value;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: EdgeInsets.only(right: getRelativeWidth(0.02)),
      width: isActive
          ? getRelativeWidth(0.05)
          : getRelativeWidth(0.03), // active gets longer
      height: getRelativeHeight(0.0045),
      decoration: BoxDecoration(
        color: isActive ? Colors.black.withOpacity(0.7) : Colors.white,
        borderRadius: BorderRadius.circular(getRelativeWidth(0.03)),
      ),
    );
  }
}
