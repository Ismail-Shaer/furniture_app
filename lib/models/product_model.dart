class ProductModel {
  final String imgUrl;
  final String rate;
  final String title;
  final String subTitle;
  final String price;

  ProductModel({
    required this.imgUrl,
    required this.rate,
    required this.title,
    required this.subTitle,
    required this.price,
  });
}

List<ProductModel> chairs = [
  ProductModel(
    imgUrl: 'assets/home_page/blue_chair.png',
    rate: '4.5',
    title: 'Blue Chair',
    subTitle: 'Armchair',
    price: " 12500",
  ),
  ProductModel(
    imgUrl: 'assets/home_page/brown_chair.png',
    rate: '4.0',
    title: 'Brown Chair',
    subTitle: 'Classic design ',
    price: " 7500",
  ),
  ProductModel(
    imgUrl: 'assets/home_page/white_chair.png',
    rate: '4.8',
    title: 'White Chair',
    subTitle: 'Modern and elegant',
    price: " 6200",
  ),
  ProductModel(
    imgUrl: 'assets/home_page/yellow_chair.png',
    rate: '4.2',
    title: 'Yellow Chair',
    subTitle: 'Armchair',
    price: " 10350",
  ),
];
