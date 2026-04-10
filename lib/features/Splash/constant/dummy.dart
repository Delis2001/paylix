
import 'package:iris/core/helper/assets_manager.dart';
import 'package:iris/feature/introduction/component/onboarding.dart';

final List<OnboardingModel> onboardingData = [
  OnboardingModel(
    title: 'Welcome to\nShopEasy!',
    image: AssetsManager.onboardingScreen3,
  ),
  OnboardingModel(
    title: 'Browse and Discover:',
    description:
        "Explore our vast collection of products with just a few taps. Whether you're looking for trendy fashion, the latest gadgets, or home essentials, we have it all! Our intuitive search and smart filters will help you find exactly what you need.",
    image: AssetsManager.onboardingScreen2,
  ),
  OnboardingModel(
    title: 'Fast Delivery:',
    description:
        'We know you\'re excited to receive your goodies, so we\'ve partnered with reliable delivery services to bring your orders to your doorstep as quickly as possible.',
    image: AssetsManager.onboardingScreen1,
  ),
  OnboardingModel(
    title: 'Stay Updated:',
    description:
        'Be the first to know about exclusive offers, discounts, and new arrivals. Keep an eye on our app notifications and subscribe to our newsletter to never miss a deal again!',
    image: AssetsManager.onboardingScreen4,
  ),
];