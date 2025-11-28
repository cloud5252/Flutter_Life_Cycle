import 'package:flutter/material.dart';

class AppLifecycleService with WidgetsBindingObserver {
  // Singleton - Poori app mein ek hi instance
  static final AppLifecycleService _instance =
      AppLifecycleService._internal();
  factory AppLifecycleService() => _instance;
  AppLifecycleService._internal() {
    print('Private constructor called: Creating the ONE instance');
  }

  // Initialize karein - main.dart mein call hoga
  void initialize() {
    WidgetsBinding.instance.addObserver(this);
  }

  // Cleanup - zaroorat pare toh
  void cleanup() {
    WidgetsBinding.instance.removeObserver(this);
  }

  // Yeh method automatically call hota hai jab app state change ho
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _onAppResumed();
        break;

      case AppLifecycleState.paused:
        _onAppPaused();
        break;

      case AppLifecycleState.inactive:
        _onAppInactive();
        break;

      case AppLifecycleState.detached:
        _onAppDetached();
        break;

      default:
        break;
    }
  }

  // App foreground mein aaye
  void _onAppResumed() {
    print('App foreground mein aa gayi');

    // Yahan global actions:
    // - API se fresh data fetch karo
    // - Notifications check karo
    // - Timers restart karo
    // - Socket connections reconnect karo
  }

  // App background mein gaye
  void _onAppPaused() {
    print('App background mein chali gayi');

    // Yahan global actions:
    // - Current state save karo (SharedPreferences/Database)
    // - API calls cancel karo
    // - Timers stop karo
    // - Heavy resources free karo
  }

  // App inactive (beech ka state)
  void _onAppInactive() {
    print('App inactive state mein hai');

    // Yahan global actions:
    // - Banking apps mein balance hide karo
    // - Video/Music pause karo (optional)
  }

  // App close hone wala hai
  void _onAppDetached() {
    print('App detached (close) ho rahi hai');

    // Yahan global actions:
    // - Final cleanup
    // - Critical data save karo
  }
}
