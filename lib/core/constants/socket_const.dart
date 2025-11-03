// ignore_for_file: constant_identifier_names

/// ==========================================
///               Socket Event Constants
/// ==========================================
library;


class SocketEvents {
  /// Order-related events
  static const orderInit = 'ORDER-INIT';
  static const orderCancel = 'ORDER-CANCEL';
  static const orderStatusUpdate = 'ORDER-STATUS-UPDATE';

  /// Live counter
  static const liveCounter = 'COUNTER_ORD';

  /// Order cart (Jahez integration)
  static const orderCartJahez = 'ORD-CRT-JAHEZ';
}
