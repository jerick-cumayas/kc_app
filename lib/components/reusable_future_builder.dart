import 'package:flutter/material.dart';

class ReusableFutureBuilder<T> extends StatelessWidget {
  final Future<T> future;
  final Widget Function(T data) onData;
  final Widget? loading;
  final Widget Function(Object error)? onError;
  final Widget? empty;

  const ReusableFutureBuilder({
    super.key,
    required this.future,
    required this.onData,
    this.loading,
    this.onError,
    this.empty,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: future,
      builder: (context, snapshot) {
        switch (snapshot.connectionState) {
          case ConnectionState.none:
            return const Center(child: Text('No connection.'));
          case ConnectionState.active:
          case ConnectionState.waiting:
            return loading ?? const Center(child: CircularProgressIndicator());
          case ConnectionState.done:
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            final data = snapshot.data;

            if (data == null || (data is List && data.isEmpty)) {
              return Center(child: Text('No data found'));
            }
            return onData(data);
        }
      },
    );
  }
}
