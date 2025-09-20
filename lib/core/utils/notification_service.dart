import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class NotificationService {
  static final NotificationService instance = NotificationService._internal();
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  NotificationService._internal();

  Future<void> initialize() async {
    // Request permission
    await _requestPermission();

    // Get FCM token
    String? token = await _messaging.getToken();
    print('FCM Token: $token');

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // Handle notification taps
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageTap);

    // Handle notification tap when app is terminated
    RemoteMessage? initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleMessageTap(initialMessage);
    }
  }

  Future<void> _requestPermission() async {
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      print('User granted provisional permission');
    } else {
      print('User declined or has not accepted permission');
    }
  }

  void _handleForegroundMessage(RemoteMessage message) {
    print('Got a message whilst in the foreground!');
    print('Message data: ${message.data}');

    if (message.notification != null) {
      print('Message also contained a notification: ${message.notification}');
      _showInAppNotification(message);
    }
  }

  void _handleMessageTap(RemoteMessage message) {
    print('Message clicked!');

    // Navigate to relevant screen based on message data
    if (message.data['userId'] != null) {
      final userId = int.tryParse(message.data['userId']);
      if (userId != null) {
        // Navigate to user detail page
        NavigationService.navigateToUserDetail(userId);
      }
    }
  }

  void _showInAppNotification(RemoteMessage message) {
    final context = NavigationService.navigatorKey.currentContext;
    if (context != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            message.notification?.body ?? 'New notification',
          ),
          action: SnackBarAction(
            label: 'View',
            onPressed: () => _handleMessageTap(message),
          ),
        ),
      );
    }
  }

  Future<String?> getToken() async {
    return await _messaging.getToken();
  }
}

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static void navigateToUserDetail(int userId) {
    navigatorKey.currentState?.pushNamed('/user-detail', arguments: userId);
  }
}