import 'package:flutter/material.dart';

/// 🧱 Padding constants
class AppPadding {
  static const all2 = EdgeInsets.all(2);
  static const all5 = EdgeInsets.all(5);
  static const all8 = EdgeInsets.all(8);
  static const all10 = EdgeInsets.all(10);
  static const all12 = EdgeInsets.all(12);
  static const all15 = EdgeInsets.all(15);
  static const all20 = EdgeInsets.all(20);

  static const horizontal5 = EdgeInsets.symmetric(horizontal: 5);
  static const horizontal10 = EdgeInsets.symmetric(horizontal: 10);
  static const horizontal15 = EdgeInsets.symmetric(horizontal: 15);
  static const horizontal20 = EdgeInsets.symmetric(horizontal: 20);
  static const horizontal30 = EdgeInsets.symmetric(horizontal: 30);
  static const horizontal50 = EdgeInsets.symmetric(horizontal: 50);

  static const vertical5 = EdgeInsets.symmetric(vertical: 5);
  static const vertical10 = EdgeInsets.symmetric(vertical: 10);
  static const vertical15 = EdgeInsets.symmetric(vertical: 15);
  static const vertical20 = EdgeInsets.symmetric(vertical: 20);

  static const v5h10 = EdgeInsets.symmetric(vertical: 5, horizontal: 10);
  static const v5h15 = EdgeInsets.symmetric(vertical: 5, horizontal: 15);
  static const v5h20 = EdgeInsets.symmetric(vertical: 5, horizontal: 20);
  static const v8h20 = EdgeInsets.symmetric(vertical: 8, horizontal: 20);
  static const v10h15 = EdgeInsets.symmetric(vertical: 10, horizontal: 15);
  static const v10h20 = EdgeInsets.symmetric(vertical: 10, horizontal: 20);
  static const v12h20 = EdgeInsets.symmetric(vertical: 12, horizontal: 20);
  static const v15h20 = EdgeInsets.symmetric(vertical: 15, horizontal: 20);
  static const v20h10 = EdgeInsets.symmetric(vertical: 20, horizontal: 10);

  static const bottom10 = EdgeInsets.only(bottom: 10);
  static const none = EdgeInsets.zero;
}

/// 📏 Spacing constants (SizedBoxes)
class Space {
  static const empty = SizedBox.shrink();
  static const zero = SizedBox(width: 0, height: 0);

  static const h5 = SizedBox(height: 5);
  static const h8 = SizedBox(height: 8);
  static const h10 = SizedBox(height: 10);
  static const h15 = SizedBox(height: 15);
  static const h20 = SizedBox(height: 20);
  static const h30 = SizedBox(height: 30);
  static const h50 = SizedBox(height: 50);
  static const h70 = SizedBox(height: 70);
  static const h100 = SizedBox(height: 100);

  static const w5 = SizedBox(width: 5);
  static const w10 = SizedBox(width: 10);
  static const w15 = SizedBox(width: 15);
  static const w20 = SizedBox(width: 20);
  static const w30 = SizedBox(width: 30);
  static const w40 = SizedBox(width: 40);
  static const w50 = SizedBox(width: 50);
}

/// 🧭 Common UI constants
class AppUI {
  static const double appBarHeight = kToolbarHeight; // 56.0
}

/// 🔑 Global widget keys (for testing or global references)
class UIKeys {
  static const userName = Key('userNameKey');
  static const search = Key('searchKey');
  static const searchInput = Key('searchInputKey');
  static const companyPlus = Key('companyPlusKey');
}
