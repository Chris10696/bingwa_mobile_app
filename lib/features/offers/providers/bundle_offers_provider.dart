import 'package:flutter/material.dart';

// Simple Bundle Model
class DemoBundle {
  final String id;
  final String bundleType;
  final String displayName;
  final String amount;
  final double priceKsh;
  final double commissionRate;
  final String durationDays;
  final String activationCode;
  
  DemoBundle({
    required this.id,
    required this.bundleType,
    required this.displayName,
    required this.amount,
    required this.priceKsh,
    required this.commissionRate,
    required this.durationDays,
    required this.activationCode,
  });
}

class BundleOffersProvider extends ChangeNotifier {
  List<DemoBundle> _bundleOffers = [];
  List<DemoBundle> _filteredOffers = [];
  bool _isLoading = false;
  String _selectedFilter = 'All';
  
  // Getters
  List<DemoBundle> get bundleOffers => _bundleOffers;
  List<DemoBundle> get filteredOffers => _filteredOffers;
  bool get isLoading => _isLoading;
  String get selectedFilter => _selectedFilter;
  
  // Initialize with mock data
  Future<void> fetchBundleOffers() async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 1));
    
    _bundleOffers = [
      DemoBundle(
        id: '1',
        bundleType: 'data',
        displayName: '1.5 GB - 3 Hrs',
        amount: '1.5 GB',
        priceKsh: 50,
        commissionRate: 5.0,
        durationDays: '3 Hrs',
        activationCode: '*180*5*2*BH*1*1#',
      ),
      DemoBundle(
        id: '2',
        bundleType: 'data',
        displayName: '350 MBS - 7 Days',
        amount: '350 MB',
        priceKsh: 49,
        commissionRate: 4.5,
        durationDays: '7 Days',
        activationCode: '*180*5*2*BH*2*1#',
      ),
      DemoBundle(
        id: '3',
        bundleType: 'data',
        displayName: '2.5GB - 7 Days',
        amount: '2.5 GB',
        priceKsh: 300,
        commissionRate: 8.0,
        durationDays: '7 Days',
        activationCode: '*180*5*2*BH*3*1#',
      ),
      DemoBundle(
        id: '4',
        bundleType: 'data',
        displayName: '6GB - 7 Days',
        amount: '6 GB',
        priceKsh: 700,
        commissionRate: 10.0,
        durationDays: '7 Days',
        activationCode: '*180*5*2*BH*4*1#',
      ),
      DemoBundle(
        id: '5',
        bundleType: 'minutes',
        displayName: '1GB - 1Hr',
        amount: '1 GB',
        priceKsh: 19,
        commissionRate: 3.0,
        durationDays: '1 Hr',
        activationCode: '*180*5*2*BH*5*1#',
      ),
      DemoBundle(
        id: '6',
        bundleType: 'data',
        displayName: '250MBS - 24 Hrs',
        amount: '250 MB',
        priceKsh: 20,
        commissionRate: 2.5,
        durationDays: '24 Hrs',
        activationCode: '*180*5*2*BH*6*1#',
      ),
    ];
    
    _filteredOffers = _bundleOffers;
    _isLoading = false;
    notifyListeners();
  }
  
  // Filter offers
  void filterOffers(String filterType) {
    _selectedFilter = filterType;
    
    if (filterType == 'All') {
      _filteredOffers = _bundleOffers;
    } else {
      _filteredOffers = _bundleOffers
          .where((offer) => offer.bundleType == filterType.toLowerCase())
          .toList();
    }
    
    notifyListeners();
  }
}