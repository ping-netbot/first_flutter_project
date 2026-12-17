import '../models/hot_offer.dart';
import '../models/product.dart';

/// The product grid, in display order.
const List<Product> products = <Product>[
  Product(id: ProductId.headphones, imagePath: 'assets/images/product_headphones.png'),
  Product(id: ProductId.watch, imagePath: 'assets/images/product_watch.png'),
  Product(id: ProductId.shoe, imagePath: 'assets/images/product_shoe.png'),
  Product(id: ProductId.bag, imagePath: 'assets/images/product_bag.png'),
  Product(id: ProductId.camera, imagePath: 'assets/images/product_camera.png'),
  Product(id: ProductId.lamp, imagePath: 'assets/images/product_lamp.png'),
];

/// The banner carousel at the top of the shopping screen.
const List<Product> bannerProducts = <Product>[
  Product(id: ProductId.watch, imagePath: 'assets/images/product_watch.png'),
  Product(id: ProductId.shoe, imagePath: 'assets/images/product_shoe.png'),
  Product(id: ProductId.camera, imagePath: 'assets/images/product_camera.png'),
];

/// The five hot offers.
const List<HotOffer> hotOffers = <HotOffer>[
  HotOffer(id: OfferId.headphones, imagePath: 'assets/images/product_headphones.png'),
  HotOffer(id: OfferId.watch, imagePath: 'assets/images/product_watch.png'),
  HotOffer(id: OfferId.delivery, imagePath: 'assets/images/store_logo.png'),
  HotOffer(id: OfferId.bundle, imagePath: 'assets/images/product_bag.png'),
  HotOffer(id: OfferId.camera, imagePath: 'assets/images/product_camera.png'),
];
