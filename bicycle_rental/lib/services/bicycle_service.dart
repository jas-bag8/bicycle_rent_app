import '../models/bicycle.dart';

class BicycleService {
  // Static list of bicycles (demo data)
  static List<Bicycle> getBicycles() {
    return [
      Bicycle(
        name: "Mountain King",
        category: "Mountain",
        price: 75.00,
        imageUrl:
            "https://off.road.cc/sites/default/files/styles/640body/public/thumbnails/image/2023%20yeti%20sb%20135%20hero.jpg?itok=wX6_4VOI",
      ),
      Bicycle(
        name: "Speedster",
        category: "Road",
        price: 80.00,
        imageUrl:
            "https://i.redd.it/700c-roadbike-to-26-conversion-v0-skzxfa07k25c1.jpg?width=3911&format=pjpg&auto=webp&s=e391ba77ed676a40fc6414f2995a1f31c977dde0",
      ),
      Bicycle(
        name: "EcoRide",
        category: "Electric",
        price: 100.00,
        imageUrl:
            "https://assets.basspro.com/image/upload/b_rgb:FFFFFF,c_pad,dpr_2.0,f_auto,h_300,q_auto,w_400/c_pad,h_300,w_400/v1/ProductImages/350/matteblack_101645411_main?pgw=1",
      ),
    ];
  }
}
