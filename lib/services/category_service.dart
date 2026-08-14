class CategoryService {
  static String categorize(String merchant) {
    final merchantName = merchant.toLowerCase();

    if (merchantName.contains('fuel') ||
        merchantName.contains('petrol') ||
        merchantName.contains('filling')) {
      return 'Fuel';
    }

    if (merchantName.contains('keells') ||
        merchantName.contains('super') ||
        merchantName.contains('supermarket') ||
        merchantName.contains('cargills')) {
      return 'Groceries';
    }

    if (merchantName.contains('interchange') ||
        merchantName.contains('bus') ||
        merchantName.contains('taxi') ||
        merchantName.contains('uber') ||
        merchantName.contains('pickme')) {
      return 'Transport';
    }

    if (merchantName.contains('restaurant') ||
        merchantName.contains('food') ||
        merchantName.contains('cafe') ||
        merchantName.contains('kfc')) {
      return 'Food';
    }

    return 'Other';
  }

  static const List<String> categories = [
    'Transport',
    'Groceries',
    'Fuel',
    'Food',
    'Shopping',
    'Bills',
    'Entertainment',
    'Other',
  ];
}
