import 'package:get/get.dart';

import '../../features/auth/views/login_screen.dart';
import '../bindings/binding_helper.dart';
import '../bindings/mobile_binding.dart';
import '../bindings/state_binding.dart';
import '../bindings/web_binding.dart';
part 'app_routes.dart';

class AppPages {
  AppPages._();

  //00 COMMON
  static const INITIAL_LOADING_SCREEN = Routes.INITIAL_LOADING_SCREEN;
  static const LOGIN1 = Routes.LOGIN1;
  static const NO_INTERNET_SCREEN = Routes.NO_INTERNET_SCREEN;
  static const IMAGE_VIEWER = Routes.IMAGE_VIEWER;
  static const PDF_VIEWER = Routes.PDF_VIEWER;
  static const INVENTORY_PDF_VIEWER = Routes.INVENTORY_PDF_VIEWER;
  static const DOCUMENT_VIEWER = Routes.DOCUMENT_VIEWER;
  static const COMMONPRINTPREVIEW = Routes.COMMONPRINTPREVIEW;

  //01 AUTHENTICATION

  static const LOGIN = Routes.LOGIN;

  static const REGISTER = Routes.REGISTER;
  static const OTP = Routes.OTP;
  static const FORGET_PASSWORD = Routes.FORGET_PASSWORD;
  static const FORGET_OTP = Routes.FORGET_OTP;
  static const SUCCESS_SCREEN = Routes.SUCCESS_SCREEN;
  static const FINGER_AUTH_SAVE_SCREEN = Routes.FINGER_AUTH_SAVE_SCREEN;
  static const INTRODUCTION_SLIDER = Routes.INTRODUCTION_SLIDER;
  static const COMMON_WEBVIEW = Routes.COMMON_WEBVIEW;
  // static const NOTIFICATION = Routes.NOTIFICATION;
  static final routes = [
    //01 AUTHENTICATION

    // GetPage(
    //   name: _Paths.LOGIN1,
    //   page: () => const LoginTestPassword(),
    //   binding: GeneralBinding(),
    // ),
    GetPage(
      name: _Paths.LOGIN,
      // page: () => const LoginTestPassword(),
      page: () => const LoginScreen(),
      binding: GeneralBinding(),
      // binding: kIsWeb ? WebBinding() : MobileBinding(),
      children: [
        // GetPage(
        //   name: _Paths.FORGET_PASSWORD,
        //   page: () => const ForgotPasswordScreen(),
        //   binding: GeneralBinding(),
        // ),
        // GetPage(
        //   name: _Paths.OTP,
        //   page: () => OTPScreen(),
        //   binding: GeneralBinding(),
        // ),
        // GetPage(
        //   name: _Paths.FORGET_OTP,
        //   page: () => ForgotOTPScreen(),
        //   binding: GeneralBinding(),
        // ),
        // GetPage(
        //   name: _Paths.SUCCESS_SCREEN,
        //   page: () => SuccessScreen(),
        //   binding: GeneralBinding(),
        // ),
        // GetPage(
        //   name: _Paths.FINGER_AUTH_SAVE_SCREEN,
        //   page: () => const FingerAuthSaveScreen(),
        //   binding: FastLoginBinding(),
        // ),
        // GetPage(
        //   name: _Paths.POLICY_SCREEN,
        //   page: () => const PrivacyPolicyScreen(),
        //   binding: GeneralBinding(),
        // ),
        // GetPage(
        //   name: _Paths.TERMS_AND_CONDITIONS,
        //   page: () => const TermsAndConditionsScreen(),
        //   binding: GeneralBinding(),
        // ),

        ////////////////////////  MOBILE SCREENS ///////////////////////////////
      ],
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => LoginScreen(),
      binding: getPlatformBinding(AuthWebBinding(), AuthMobileBinding()),
    ),
    // 00 COMMON
    // GetPage(
    //   name: _Paths.INITIAL_LOADING_SCREEN,
    //   page: () => const InitialLoadingScreen(),
    //   binding: GeneralBinding(),
    // ),
    // GetPage(
    //   name: _Paths.DASHBOARD,
    //   page: () => const DashBoardScreen(),
    //   binding: AdminSubscriptionBinding(),
    // ),
    // GetPage(
    //   name: _Paths.COMMON_WEBVIEW,
    //   page: () => CommonSubscriptionWebView(),
    //   binding: AdminSubscriptionBinding(),
    // ),

    // GetPage(
    //   name: _Paths.NO_INTERNET_SCREEN,
    //   page: () => const NoInternetScreen(),
    // ),
    // GetPage(
    //   name: _Paths.IMAGE_VIEWER,
    //   page: () => ImageViewer(),
    // ),
    // GetPage(
    //     name: _Paths.DOCUMENT_VIEWER,
    //     page: () => const DocumentViewerInventory(),
    //     binding: PrinterBinding()),
    // GetPage(
    //     name: _Paths.PDF_VIEWER,
    //     page: () => const PdfViewerScreen(),
    //     binding: PrinterBinding()),

    // GetPage(
    //     name: _Paths.INVENTORY_PDF_VIEWER,
    //     page: () => const InvoicePage(),
    //     binding: PrinterBinding()),

    // GetPage(
    //     name: _Paths.COMMONPRINTPREVIEW,
    //     page: () => const CommonPrintPreview(),
    //     binding: PrinterBinding()),

    // ),
    // ]),

    //03 DASHBOARD

    // GetPage(
    //   name: _Paths.NOTIFICATION,
    //   page: () => const NotificationScreenHome(),
    //   binding: HomeBinding(),
    // ),

    //05 HOME
    // GetPage(
    //     name: _Paths.HOME,
    //     page: () => const Home(),
    //     binding: HomeBinding(),
    //     children: const [

    //     ]),

    // //05 HOME
    // GetPage(
    //     name: _Paths.ADMIN_PROFILE,
    //     page: () => const AdminProfileScreen(),
    //     binding: AdminHomeBinding(),
    // children: const [
    // GetPage(
    //   name: _Paths.PENDING,
    //   page: () => SalesPending(),
    //   binding: SalesBinding(),
    // ),
    // ]),

    // GetPage(
    //     name: _Paths.ADMIN_HOME,
    //     page: () => const MyCompaniesScreen(),
    //     binding: AdminHomeBinding(),
    //     children: const []),

    // GetPage(
    //   name: _Paths.RESET_PASSWORD,
    //   page: () => const ResetPasswordScreen(),
    //   binding: HomeBinding(),
    // ),
    // GetPage(
    //   name: _Paths.DELETE_ACCOUNT,
    //   page: () => const AccountDeletionRequest(),
    //   binding: HomeBinding(),
    // ),

    // GetPage(
    //   name: _Paths.PAYMENT_HYPER_PAY,
    //   page: () => ReadyScreen(),
    //   // page: () => const CustomPaymentScreen(),
    // ),
  ];
}
