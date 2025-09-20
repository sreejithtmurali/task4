import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null, 'No instance of S was loaded.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;
      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
    'No instance of S present in the widget tree.');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of(context, S);
  }

  String get app_name => Intl.message('ReqRes Demo', name: 'app_name');
  String get splash_loading => Intl.message('Starting up...', name: 'splash_loading');
  String get login_title => Intl.message('Sign in with Google', name: 'login_title');
  String get login_signin_google => Intl.message('Sign in with Google', name: 'login_signin_google');
  String get login_error => Intl.message('Failed to sign in. Try again.', name: 'login_error');
  String get home_title => Intl.message('Users', name: 'home_title');
  String get pull_to_refresh => Intl.message('Pull to refresh', name: 'pull_to_refresh');
  String get no_network_title => Intl.message('No Network', name: 'no_network_title');
  String get no_network_message => Intl.message('You are offline. Connect to the internet to load data.', name: 'no_network_message');
  String get retry => Intl.message('Retry', name: 'retry');
  String get profile_title => Intl.message('Profile', name: 'profile_title');
  String get profile_signout => Intl.message('Sign out', name: 'profile_signout');
  String get user_detail_title => Intl.message('User Details', name: 'user_detail_title');
  String get user_create_title => Intl.message('Create User', name: 'user_create_title');
  String get user_edit_title => Intl.message('Edit User', name: 'user_edit_title');
  String get user_delete_confirmation => Intl.message('Are you sure you want to delete this user?', name: 'user_delete_confirmation');
  String get create_success => Intl.message('User created successfully.', name: 'create_success');
  String get edit_success => Intl.message('User updated successfully.', name: 'edit_success');
  String get delete_success => Intl.message('User deleted successfully.', name: 'delete_success');
  String get action_disabled_offline => Intl.message('This action is disabled while offline.', name: 'action_disabled_offline');
  String get error_fetching_data => Intl.message('Error fetching data.', name: 'error_fetching_data');
  String get notification_opening => Intl.message('Opening notification...', name: 'notification_opening');
  String get ok => Intl.message('OK', name: 'ok');
  String get cancel => Intl.message('Cancel', name: 'cancel');
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'hi'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}

Future<bool> initializeMessages(String localeName) async {
  // This would normally load the actual translation messages
  // For now, we'll return true as if messages were loaded
  return true;
}// TODO Implement this library.