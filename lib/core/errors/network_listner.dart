import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'network_error.dart';

class NetworkListener extends StatefulWidget {
  final Widget child;

  const NetworkListener({super.key, required this.child});

  @override
  State<NetworkListener> createState() => _NetworkListenerState();
}

class _NetworkListenerState extends State<NetworkListener> {

  late StreamSubscription<List<ConnectivityResult>> subscription;
  bool isOffline = false;

  @override
  void initState() {
    super.initState();

    _checkInternet();

    subscription =
        Connectivity().onConnectivityChanged.listen((results) async {
          await _checkInternet();
        });
  }

  Future<void> _checkInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      final hasInternet =
          result.isNotEmpty && result[0].rawAddress.isNotEmpty;

      setState(() {
        isOffline = !hasInternet;
      });

    } catch (_) {
      setState(() {
        isOffline = true;
      });
    }
  }

  @override
  void dispose() {
    subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,

        if (isOffline)
          const NoInternetScreen(),
      ],
    );
  }
}