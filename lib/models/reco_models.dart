import 'package:material_ui/material_ui.dart';

enum AppRole { customer, driver, admin }

enum ServiceType {
  brokenCar(
    id: 'broken_car',
    title: 'سحب السيارات المعطلة',
    shortTitle: 'سحب السيارات\nالمعطلة',
    subtitle: 'سحب سريع وآمن للمركبات المتعطلة أو المتضررة',
    basePrice: 120,
    extraFee: 20,
    imagePath: 'assets/images/service_towing.jpg',
    icon: Icons.car_crash_rounded,
  ),
  roadside(
    id: 'roadside',
    title: 'المساعدة على الطريق',
    shortTitle: 'المساعدة\nعلى الطريق',
    subtitle: 'بطارية، تبديل إطارات، وقود طارئ أو فتح أقفال',
    basePrice: 80,
    extraFee: 15,
    imagePath: 'assets/images/service_roadside.jpg',
    icon: Icons.build_rounded,
  ),
  safeTransport(
    id: 'safe_transport',
    title: 'نقل السيارات السليمة',
    shortTitle: 'نقل السيارات\nالسليمة',
    subtitle: 'نقل احترافي للسيارات الفاخرة والجديدة بين الإمارات',
    basePrice: 220,
    extraFee: 30,
    imagePath: 'assets/images/service_transport.jpg',
    icon: Icons.directions_car_filled_rounded,
  );

  const ServiceType({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.subtitle,
    required this.basePrice,
    required this.extraFee,
    required this.imagePath,
    required this.icon,
  });

  final String id;
  final String title;
  final String shortTitle;
  final String subtitle;
  final int basePrice;
  final int extraFee;
  final String imagePath;
  final IconData icon;
}

enum TowTruckType {
  standard(
    title: 'سطحة عادية',
    subtitle: 'مناسبة لمعظم سيارات السيدان',
    surcharge: 0,
  ),
  hydraulic(
    title: 'سطحة هيدروليك',
    subtitle: 'نزول كامل للسيارات المنخفضة والفاخرة',
    surcharge: 60,
  ),
  closed(
    title: 'سطحة مغلقة',
    subtitle: 'حماية تامة للسيارات الفارهة والكلاسيكية',
    surcharge: 140,
  );

  const TowTruckType({
    required this.title,
    required this.subtitle,
    required this.surcharge,
  });

  final String title;
  final String subtitle;
  final int surcharge;
}

enum PaymentMethod {
  cash('نقداً', Icons.payments_outlined),
  card('بطاقة', Icons.credit_card_rounded);

  const PaymentMethod(this.label, this.icon);

  final String label;
  final IconData icon;
}

class VehicleInfo {
  VehicleInfo({
    required this.name,
    required this.emirateCode,
    required this.plateNumber,
    required this.isWorking,
    required this.tiresGood,
    this.hasPhoto = false,
  });

  String name;
  String emirateCode;
  String plateNumber;
  bool isWorking;
  bool tiresGood;
  bool hasPhoto;

  VehicleInfo copyWith({
    String? name,
    String? emirateCode,
    String? plateNumber,
    bool? isWorking,
    bool? tiresGood,
    bool? hasPhoto,
  }) {
    return VehicleInfo(
      name: name ?? this.name,
      emirateCode: emirateCode ?? this.emirateCode,
      plateNumber: plateNumber ?? this.plateNumber,
      isWorking: isWorking ?? this.isWorking,
      tiresGood: tiresGood ?? this.tiresGood,
      hasPhoto: hasPhoto ?? this.hasPhoto,
    );
  }
}

class OrderRecord {
  OrderRecord({
    required this.id,
    required this.pickup,
    required this.dropoff,
    required this.service,
    required this.truckType,
    required this.vehicleName,
    required this.totalPrice,
    required this.paymentMethod,
    required this.dateLabel,
    required this.statusLabel,
    required this.driverName,
    required this.isActive,
    this.progressStep = 2,
  });

  final String id;
  final String pickup;
  final String dropoff;
  final ServiceType service;
  final TowTruckType truckType;
  final String vehicleName;
  final int totalPrice;
  final PaymentMethod paymentMethod;
  final String dateLabel;
  String statusLabel;
  final String driverName;
  bool isActive;
  int progressStep;
}

class WalletTransaction {
  const WalletTransaction({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isCredit,
    required this.date,
  });

  final String title;
  final String subtitle;
  final int amount;
  final bool isCredit;
  final String date;
}

class AppState extends ChangeNotifier {
  AppRole role = AppRole.customer;
  bool isAuthenticated = false;
  bool isGuest = false;

  // Customer booking draft state
  ServiceType selectedService = ServiceType.brokenCar;
  TowTruckType selectedTruck = TowTruckType.standard;
  PaymentMethod selectedPayment = PaymentMethod.cash;
  String pickupLocation = 'برج خليفة - دبي';
  String dropoffLocation = 'مطار دبي الدولي';

  VehicleInfo vehicle = VehicleInfo(
    name: 'تويوتا كامري 2024',
    emirateCode: 'U',
    plateNumber: '12345',
    isWorking: true,
    tiresGood: true,
  );

  // Driver state
  bool driverOnline = true;
  int driverTodayTrips = 5;
  int driverTodayEarnings = 680;
  bool driverPhotosCaptured = true;
  int driverEarningsPeriod = 1; // 0: day, 1: week, 2: month

  // Admin state
  final Map<ServiceType, bool> adminEnabledServices = {
    ServiceType.brokenCar: true,
    ServiceType.roadside: true,
    ServiceType.safeTransport: true,
  };

  // Wallet
  int walletBalance = 420;
  final List<WalletTransaction> transactions = [
    const WalletTransaction(
      title: 'شحن المحفظة',
      subtitle: 'بطاقة فيزا •••• 4821',
      amount: 500,
      isCredit: true,
      date: 'اليوم، 10:15 ص',
    ),
    const WalletTransaction(
      title: 'طلب سطحة #4826',
      subtitle: 'دبي ← أبوظبي',
      amount: 220,
      isCredit: false,
      date: 'أمس، 6:40 م',
    ),
    const WalletTransaction(
      title: 'المساعدة على الطريق #4811',
      subtitle: 'الشارقة - المجاز',
      amount: 95,
      isCredit: false,
      date: '19 ديسمبر',
    ),
  ];

  // Orders
  final List<OrderRecord> orders = [
    OrderRecord(
      id: '#4826',
      pickup: 'دبي - شارع الشيخ زايد',
      dropoff: 'أبوظبي - وسط المدينة',
      service: ServiceType.brokenCar,
      truckType: TowTruckType.standard,
      vehicleName: 'تويوتا كامري 2024',
      totalPrice: 140,
      paymentMethod: PaymentMethod.cash,
      dateLabel: 'اليوم، 09:41 ص',
      statusLabel: 'في الطريق',
      driverName: 'أحمد محمد',
      isActive: true,
      progressStep: 2,
    ),
    OrderRecord(
      id: '#4825',
      pickup: 'الشارقة - المجاز',
      dropoff: 'دبي - ديرة',
      service: ServiceType.roadside,
      truckType: TowTruckType.standard,
      vehicleName: 'تويوتا كامري 2024',
      totalPrice: 95,
      paymentMethod: PaymentMethod.card,
      dateLabel: 'أمس، 04:20 م',
      statusLabel: 'مكتمل',
      driverName: 'خالد المنصوري',
      isActive: false,
      progressStep: 3,
    ),
    OrderRecord(
      id: '#4819',
      pickup: 'دبي مارينا',
      dropoff: 'مطار دبي الدولي',
      service: ServiceType.safeTransport,
      truckType: TowTruckType.hydraulic,
      vehicleName: 'نيسان باترول 2023',
      totalPrice: 310,
      paymentMethod: PaymentMethod.card,
      dateLabel: '16 ديسمبر',
      statusLabel: 'مكتمل',
      driverName: 'سالم الزعابي',
      isActive: false,
      progressStep: 3,
    ),
  ];

  int get draftServicePrice => selectedService.basePrice + selectedTruck.surcharge;
  int get draftExtraFee => selectedService.extraFee;
  int get draftTotalPrice => draftServicePrice + draftExtraFee;

  void signIn({bool guest = false}) {
    isAuthenticated = true;
    isGuest = guest;
    notifyListeners();
  }

  void signOut() {
    isAuthenticated = false;
    isGuest = false;
    role = AppRole.customer;
    notifyListeners();
  }

  void switchRole(AppRole newRole) {
    role = newRole;
    notifyListeners();
  }

  void selectService(ServiceType service) {
    selectedService = service;
    notifyListeners();
  }

  void selectTruck(TowTruckType truck) {
    selectedTruck = truck;
    notifyListeners();
  }

  void selectPayment(PaymentMethod method) {
    selectedPayment = method;
    notifyListeners();
  }

  void updateLocations(String pickup, String dropoff) {
    pickupLocation = pickup;
    dropoffLocation = dropoff;
    notifyListeners();
  }

  void saveVehicle(VehicleInfo newVehicle) {
    vehicle = newVehicle;
    notifyListeners();
  }

  OrderRecord confirmNewOrder() {
    final newOrder = OrderRecord(
      id: '#${4827 + orders.length}',
      pickup: pickupLocation,
      dropoff: dropoffLocation,
      service: selectedService,
      truckType: selectedTruck,
      vehicleName: vehicle.name,
      totalPrice: draftTotalPrice,
      paymentMethod: selectedPayment,
      dateLabel: 'الآن',
      statusLabel: 'في الطريق',
      driverName: 'أحمد محمد',
      isActive: true,
      progressStep: 2,
    );
    orders.insert(0, newOrder);
    if (selectedPayment == PaymentMethod.card && walletBalance >= draftTotalPrice) {
      walletBalance -= draftTotalPrice;
      transactions.insert(
        0,
        WalletTransaction(
          title: 'طلب ${selectedService.title} ${newOrder.id}',
          subtitle: '$pickupLocation ← $dropoffLocation',
          amount: draftTotalPrice,
          isCredit: false,
          date: 'الآن',
        ),
      );
    }
    notifyListeners();
    return newOrder;
  }

  void toggleDriverOnline(bool value) {
    driverOnline = value;
    notifyListeners();
  }

  void completeDriverTrip(int profit) {
    driverTodayTrips += 1;
    driverTodayEarnings += profit;
    notifyListeners();
  }

  void setDriverEarningsPeriod(int period) {
    driverEarningsPeriod = period;
    notifyListeners();
  }

  void topUpWallet(int amount) {
    walletBalance += amount;
    transactions.insert(
      0,
      WalletTransaction(
        title: 'شحن المحفظة',
        subtitle: 'بطاقة فيزا •••• 4821',
        amount: amount,
        isCredit: true,
        date: 'الآن',
      ),
    );
    notifyListeners();
  }

  void toggleAdminService(ServiceType service) {
    adminEnabledServices[service] = !(adminEnabledServices[service] ?? true);
    notifyListeners();
  }
}
