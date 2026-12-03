/// All user-facing text lives here so we can add Pidgin and other
/// languages later without hunting through widgets.
/// Rule: plain trader words, no accounting terms.
abstract final class AppStrings {
  static const appName = 'Monceed';

  // Navigation
  static const navHome = 'Home';
  static const navReceipts = 'Receipts';

  // Home
  static const moneySpent = 'Money spent';
  static const receiptsSaved = 'Receipts saved';
  static const thisMonth = 'This month';
  static const scanReceipt = 'SCAN RECEIPT';
  static const myReceipts = 'MY RECEIPTS';
  static const addByHand = 'No receipt? Add by hand';

  // Receipts
  static const noReceiptsTitle = 'No receipts yet';
  static const noReceiptsBody =
      'Scan a receipt or add a purchase by hand. It will show here.';

  // Temporary
  static const comingSoon = 'Coming soon';
}
