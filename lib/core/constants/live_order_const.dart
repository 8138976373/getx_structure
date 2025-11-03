// ignore_for_file: constant_identifier_names

/// ================================================
///               LIVE ORDER CONSTANTS
/// ================================================
library;


class LiveOrderActions {
  static const save = 'SAVEORDER';
  static const addMore = 'ADDMORE';
  static const pay = 'PAYORDER';
  static const pending = 'PENDINGORDER';
  static const init = 'INITORDER';
}

class LiveOrderStatus {
  static const pending = 'pending_label';
  static const all = 'all_label';
  static const accepted = 'accepted_label';
  static const ready = 'order_ready_label';
  static const delivered = 'delivered_label';
  static const internalService = 'internal_service_label';
  static const externalService = 'external_service_label';
  static const reservation = 'reservation_label';
}

class LiveOrderType {
  static const takeOut = 'take_out_label';
  static const eatIn = 'eat_in_label';
  static const delivery = 'delivery_label';
  static const driveThru = 'drive_thru_label';
  static const product = 'PRODUCT';
  static const internalService = 'internal_service_label';
  static const externalService = 'external_service_label';
  static const reservation = 'reservation_label';
}

class LiveOrderTime {
  static const date = 'date_label';
  static const month = 'month_label';
}

class LiveOrderSales {
  static const invoice = 'invoice_sales_label';
  static const counter = 'counter_sales_label';
}
