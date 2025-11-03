part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  //00 COMMON
  static const INITIAL_LOADING_SCREEN = _Paths.INITIAL_LOADING_SCREEN;
  static const INTRODUCTION_SLIDER = _Paths.INTRODUCTION_SLIDER;
  static const IMAGE_VIEWER = _Paths.IMAGE_VIEWER;
  static const PDF_VIEWER = _Paths.PDF_VIEWER;
  static const INVENTORY_PDF_VIEWER = _Paths.INVENTORY_PDF_VIEWER;
  static const DOCUMENT_VIEWER = _Paths.DOCUMENT_VIEWER;
  static const COMMONPRINTPREVIEW = _Paths.COMMONPRINTPREVIEW;
  static const LOGIN1 = _Paths.LOGIN1;

  //01 AUTHENTICATION
  static const NO_INTERNET_SCREEN = _Paths.NO_INTERNET_SCREEN;
  static const LOGIN = _Paths.LOGIN;
  static const SUBSCRIPTION_INIT = _Paths.SUBSCRIPTION_INIT;
  static const BUY_USER_INIT = _Paths.BUY_USER_INIT;
  static const BUY_USER_CHECKOUT = _Paths.BUY_USER_CHECKOUT;
  static const PAYMENT_CHECKOUT = _Paths.PAYMENT_CHECKOUT;
  static const PAYMENT_SUCCESS = _Paths.PAYMENT_SUCCESS;
  static const PAYMENT_BILL_DETAILS = _Paths.PAYMENT_BILL_DETAILS;
  static const SUBSCRIPTION_CHECKOUT = _Paths.SUBSCRIPTION_CHECKOUT;
  static const MERCHANT_PROFILE = _Paths.MERCHANT_PROFILE;
  static const REGISTER = _Paths.REGISTER;
  static const OTP = _Paths.OTP;
  static const FORGET_PASSWORD = _Paths.FORGET_PASSWORD;
  static const FORGET_OTP = _Paths.FORGET_OTP;
  static const SUCCESS_SCREEN = _Paths.SUCCESS_SCREEN;
  static const FINGER_AUTH_SAVE_SCREEN = _Paths.FINGER_AUTH_SAVE_SCREEN;
  static const POLICY_SCREEN = _Paths.POLICY_SCREEN;
  static const TERMS_AND_CONDITIONS = _Paths.TERMS_AND_CONDITIONS;
  static const DASHBOARD = _Paths.DASHBOARD;
  static const COMMON_WEBVIEW = _Paths.COMMON_WEBVIEW;
  static const INTEGRATION_DASHBOARD = _Paths.INTEGRATION_DASHBOARD;
}

abstract class _Paths {
  //00 COMMON
  static const INITIAL_LOADING_SCREEN = '/initial';
  static const NO_INTERNET_SCREEN = '/no-internet';
  static const IMAGE_VIEWER = '/image-viewer';
  static const PDF_VIEWER = '/pdf-viewer';
  static const INVENTORY_PDF_VIEWER = '/inv-pdf-viewer';
  static const DOCUMENT_VIEWER = '/document-viewer';
  static const COMMONPRINTPREVIEW = '/common-print-preview';
  static const SUBSCRIPTION_INIT = '/subscription-init';
  static const BUY_USER_INIT = '/buy-user-init';
  static const BUY_USER_CHECKOUT = '/buy-user-checkout';
  static const PAYMENT_CHECKOUT = '/payment-checkout';
  static const PAYMENT_SUCCESS = '/payment-success';
  static const PAYMENT_BILL_DETAILS = '/payment-bill-details';
  static const SUBSCRIPTION_CHECKOUT = '/subscription-payment';
  static const MERCHANT_PROFILE = '/merchant-profile';
  static const DASHBOARD = '/dashboard';
  static const COMMON_WEBVIEW = '/common-webview';
  static const INTEGRATION_DASHBOARD = '/integration-dashboard';

  //01 AUTHENTICATION
  static const M_AUTH = '/auth';
  static const LOGIN = '$M_AUTH/login';
  static const LOGIN1 = '$M_AUTH/login1';
  static const FORGET_PASSWORD = '$M_AUTH/forget-password';
  static const REGISTER = '$M_AUTH/register';
  static const FORGET_OTP = '$M_AUTH/forget-otp';
  static const OTP = '$M_AUTH/otp';
  static const SUCCESS_SCREEN = '$M_AUTH/forgot-success';
  static const FINGER_AUTH_SAVE_SCREEN = '$M_AUTH/finger-save';
  static const INTRODUCTION_SLIDER = '$M_AUTH/intro-sliders';
  static const POLICY_SCREEN = '$M_AUTH/policy';
  static const TERMS_AND_CONDITIONS = '$M_AUTH/terms';

}
