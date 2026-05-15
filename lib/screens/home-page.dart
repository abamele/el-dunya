import 'dart:async';

import 'package:card_swiper/card_swiper.dart';
import 'package:eldunya/screens/about-us.dart';
import 'package:eldunya/screens/contact-us.dart';
import 'package:eldunya/screens/footer-page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../responsives/responsive.dart';
import 'most-product-sales-details.dart';
import 'most-sales-product.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  SwiperController _swiperController = SwiperController();
  bool _isHovering = false;
  int _hoveredIndex = -1; // Add this to your state
  Timer? _hoverTimer;

  void _handleMenuHover(int index) {
    _hoverTimer?.cancel();
    setState(() {
      _isHovering = true;
      _hoveredIndex = index;
    });
  }

  void _handleMenuExit() {
    _hoverTimer = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _isHovering = false;
          _hoveredIndex = -1;
        });
      }
    });
  }

  @override
  void dispose() {
    _hoverTimer?.cancel();
    super.dispose();
  }

  List images = [
    "assets/entry_slider_image_1.png",
    "assets/entry_slider_image_2.png",
    "assets/entry_slider_image_3.png",
    "assets/entry_slider_image_4.png",
    "assets/entry_slider_image_5.png",
    "assets/entry_slider_image_6.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Responsive(
        mobile: Column(
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 2,
                  child: Swiper(
                    itemCount: images.length,
                    itemBuilder: (context, index) {
                      final image = images[index];
                      return Image.asset(image, fit: BoxFit.fill);
                    },
                    indicatorLayout: PageIndicatorLayout.COLOR,
                    physics: NeverScrollableScrollPhysics(),
                    controller: _swiperController,
                    autoplay: true,
                    pagination: const SwiperPagination(
                      margin: EdgeInsets.only(bottom: 25),
                      alignment: Alignment.bottomCenter,
                      builder: DotSwiperPaginationBuilder(
                        //size: 12,
                        color: Colors.white,
                        activeColor: Color(0xff00416A),
                      ),
                    ),
                    //control: const SwiperControl(color: Colors.black),
                  ),
                ),
              ],
            ),
          ],
        ),
        tablet: Column(
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 3.4,
                  child: Swiper(
                    itemCount: images.length,
                    itemBuilder: (context, index) {
                      final image = images[index];
                      return Image.asset(image, fit: BoxFit.fill);
                    },
                    indicatorLayout: PageIndicatorLayout.COLOR,
                    physics: NeverScrollableScrollPhysics(),
                    controller: _swiperController,
                    autoplay: true,
                    pagination: const SwiperPagination(
                      margin: EdgeInsets.only(bottom: 25),
                      alignment: Alignment.bottomCenter,
                      builder: DotSwiperPaginationBuilder(
                        //size: 12,
                        color: Colors.white,
                        activeColor: Color(0xff00416A),
                      ),
                    ),
                    //control: const SwiperControl(color: Colors.black),
                  ),
                ),
              ],
            ),
          ],
        ),
        desktop: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                color: Colors.black12,
                height: 40,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Icon(CupertinoIcons.phone_fill, size: 20),
                          SizedBox(width: 4.0),
                          Text("Bize Ulaş: +90 532 161 64 79"),
                        ],
                      ),
                    ),
                    Container(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            InkWell(
                              child: Text("Hakkımızda"),
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => AboutUs(),
                                  ),
                                );
                              },
                            ),
                            SizedBox(width: 15),
                            InkWell(
                              child: Text("İletişim"),
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => ContactUs(),
                                  ),
                                );
                              },
                            ),
                            SizedBox(width: 15),
                            InkWell(child: Text("Giriş Yap"), onTap: () {}),
                            SizedBox(width: 15),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                color: Colors.black12,
                child: Column(
                  children: [
                    Container(
                      height: 60,
                      color: Colors.white,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 40, top: 8.0),
                            child: Image.asset("assets/estetable_logo.png"),
                          ),
                          Spacer(),
                          MouseRegion(
                            onEnter: (_) => _handleMenuHover(0),
                            onExit: (_) => _handleMenuExit(),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                "Yeni Ürünler ve Öne Çıkanlar",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          MouseRegion(
                            onEnter: (_) => _handleMenuHover(1),
                            onExit: (_) => _handleMenuExit(),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                "Ev Dekorasyon",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          MouseRegion(
                            onEnter: (_) => _handleMenuHover(2),
                            onExit: (_) => _handleMenuExit(),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                "Yatak Odası",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          Spacer(),
                          // Search bar
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 20),
                            width: MediaQuery.of(context).size.width * 0.12,
                            height: 40,
                            decoration: BoxDecoration(color: Colors.white),
                            child: Center(
                              child: TextField(
                                textAlign: TextAlign.start,
                                decoration: InputDecoration(
                                  suffixIcon: Icon(Icons.search),
                                  hintText: 'Ara...',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Icons
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: IconButton(
                              icon: Icon(CupertinoIcons.heart),
                              onPressed: () {},
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: IconButton(
                              icon: Icon(CupertinoIcons.bag),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Dropdown content
                    MouseRegion(
                      onEnter: (_) => _handleMenuHover(_hoveredIndex),
                      onExit: (_) => _handleMenuExit(),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        height: _isHovering ? 400 : 0,
                        color: Colors.grey[200],
                        child:
                            _isHovering ? _getMenuContent(_hoveredIndex) : null,
                      ),
                    ),
                    // Extra info text
                    SizedBox(height: 10),
                    Center(
                      child: Text(
                        "Türkiye’de cenkdekor.com üzerinden şu an için alışveriş yapalirsiniz.",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Center(child: Text("Daha fazla bilgi edinin.")),
                    SizedBox(height: 10),
                  ],
                ),
              ),
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 3.2,
                    child: Swiper(
                      itemCount: images.length,
                      itemBuilder: (context, index) {
                        final image = images[index];
                        return Image.asset(image, fit: BoxFit.fill);
                      },
                      indicatorLayout: PageIndicatorLayout.COLOR,
                      physics: NeverScrollableScrollPhysics(),
                      controller: _swiperController,
                      autoplay: true,
                      autoplayDelay: 8000,
                      duration: 3000,
                      pagination: const SwiperPagination(
                        margin: EdgeInsets.only(bottom: 25),
                        alignment: Alignment.bottomCenter,
                        builder: DotSwiperPaginationBuilder(
                          //size: 12,
                          color: Colors.white,
                          activeColor: Color(0xff00416A),
                        ),
                      ),
                      //control: const SwiperControl(color: Colors.black),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 40.0, right: 40, top: 20),
                child: Text(
                  textAlign: TextAlign.center,
                  "TÜRKİYE’DE CENK-DEKOR ÜRÜNLERİNİ NASIL SATIN ALABİLİRSİN?",
                  style: GoogleFonts.anton(fontSize: 80),
                ),
              ),
              Text(
                textAlign: TextAlign.center,
                "Favori ürünlerini sana en yakın Cenk-Dekor mağazasında bulabilirsin. Mağazalarımıza ulaşamıyor ya da aradığın ürünü bulamıyor musun?",
                style: TextStyle(fontSize: 16),
              ),
              Text(
                textAlign: TextAlign.center,
                "Türkiye genelinde fiziksel mağazaları ve/veya online alışveriş olanağıyla ürünlerimize ulaşabileceğin pek çok satış ortağımız var.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 30),
              Container(
                margin: EdgeInsets.only(left: 60, right: 60),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          alignment: Alignment.topLeft,
                          margin: EdgeInsets.only(left: 20),
                          child: Text(
                            "En Çok Satan Ürünler",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 36,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Container(
                          child: Row(
                            children: [
                              InkWell(
                                child: Text(
                                  "Tümünü Keşfet",
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => MostSalesProdcut(),
                                    ),
                                  );
                                },
                              ),
                              SizedBox(width: 15),
                              Icon(Icons.arrow_back_ios),
                              SizedBox(width: 15),
                              Icon(Icons.arrow_forward_ios_outlined),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 510,
                      child: ListView.builder(
                        itemCount: 6,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          double imageWidth =
                              MediaQuery.of(context).size.width * 0.3;

                          return InkWell(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  InkWell(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Container(
                                        width: imageWidth,
                                        height:
                                            MediaQuery.of(context).size.height *
                                            0.5,
                                        padding: EdgeInsets.all(10),
                                        child: Image.asset(
                                          "assets/SnapInsta_1.jpg",
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  SizedBox(
                                    width: imageWidth,
                                    child: Text(
                                      'Nike Air Max Dn x LEGO® Collection',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  SizedBox(
                                    width: imageWidth,
                                    child: Text(
                                      'Older Kids\' Shoes',
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  SizedBox(
                                    width: imageWidth,
                                    child: Text(
                                      '₺109.99',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder:
                                      (context) => MostProductSalesDetails(),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Container(
                margin: EdgeInsets.only(left: 60, right: 60),
                child: Column(
                  children: [
                    Container(
                      alignment: Alignment.topLeft,
                      margin: EdgeInsets.only(left: 20),
                      child: Text(
                        "En Yeni ve Mükemmel Ürünler",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 36,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 520,
                      child: ListView.builder(
                        itemCount: 6,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          double imageWidth =
                              MediaQuery.of(context).size.width * 0.3;

                          return Padding(
                            padding: const EdgeInsets.only(right: 16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Container(
                                      width: imageWidth,
                                      height:
                                          MediaQuery.of(context).size.height *
                                          0.5,
                                      padding: EdgeInsets.all(10),
                                      child: Image.asset(
                                        "assets/SnapInsta_2.jpg",
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                SizedBox(
                                  width: imageWidth,
                                  child: Text(
                                    'Nike Mercurial Superfly 10 Elite',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(
                                  width: imageWidth,
                                  child: Text(
                                    'Nike Tam Boy Fermuarlı Fleece Erkek Kapüşonlu Futbol Üstü',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(
                                  width: imageWidth,
                                  child: Text(
                                    '₺14.999',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Container(
                margin: EdgeInsets.only(left: 60, right: 60),
                child: Column(
                  children: [
                    Container(
                      alignment: Alignment.topLeft,
                      margin: EdgeInsets.only(left: 20),
                      child: Text(
                        "Daha Fazlasını Keşfet",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 36,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 560,
                      child: ListView.builder(
                        itemCount: 6,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          double imageWidth =
                              MediaQuery.of(context).size.width * 0.3;

                          return Padding(
                            padding: const EdgeInsets.only(right: 16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Container(
                                      width: imageWidth,
                                      height:
                                          MediaQuery.of(context).size.height *
                                          0.5,
                                      padding: EdgeInsets.all(10),
                                      child: Image.asset(
                                        "assets/SnapInsta_3.jpg",
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                SizedBox(
                                  width: imageWidth,
                                  child: Text(
                                    'Nike Mercurial Superfly 10 Elite',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(
                                  width: imageWidth,
                                  child: Text(
                                    'Nike Tam Boy Fermuarlı Fleece Erkek Kapüşonlu Futbol Üstü',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(
                                  width: imageWidth,
                                  child: Text(
                                    '₺14.999',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 60),
              Image.asset("assets/Screenshot 2025-07-27.png"),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/starIcon.png",
                            height: 70,
                            width: 70,
                          ),
                          Text(
                            "Kaliteli Ürünler",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "Kendi evimiz için tercih etmeyeceğimiz kalitedeki ürünlere, raflarımızda ve internet sitemizde yer vermeyiz.",
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Container(
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/icons_5.png",
                            height: 70,
                            width: 70,
                          ),
                          Text(
                            "İade Kolaylığı",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "CENKDEKOR’dan yapılan alışverişlerde 14 gün içinde iade garantisi mevcuttur. cenkdekor.com’dan aldığınız ürünü dilerseniz mağazamızdan da iade ederek iade çeki alabilirsiniz.",
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Container(
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/icons_2.png",
                            height: 70,
                            width: 70,
                          ),
                          Text(
                            "%100 Müşteri Odaklılık",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "Tüm soru ve önerileriniz için hafta içi ve Cumartesi günü 08:00-17:15 arasında +(90) 532 161 64 79'den bize ulaşabilirsiniz.",
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Container(
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/icons_4.png",
                            height: 70,
                            width: 70,
                          ),
                          Text(
                            "Geniş Ürün Yelpazesi",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Ev alışverişi yapmak isteyenlere, tek çatı altında geniş bir ürün yelpazesi sunuyoruz. Sloganımız “Burada her şey evim için”',
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: Container(
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/icons_3.png",
                            height: 70,
                            width: 70,
                          ),
                          Text(
                            "365 Gün Uygun Fiyat",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'CENKDEKOR agresif kampanyalara fon ayırmak için yüksek seviyeden fiyatlama yapmaz. Müşterilerine ‘sürekli uygun fiyat’ sunmayı hedefler.',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Image.asset("assets/Screenshot_trait 2025-07-27.png"),
              SizedBox(height: 40),
              FooterPage(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getMenuContent(int index) {
    switch (index) {
      case 0: // Yeni Ürünler ve Öne Çıkanlar
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _menuSection('New Arrivals', ['All New Items', 'Limited Edition']),
            _menuSection('Featured', ['Best Sellers', 'Customer Favorites']),
            _menuSection('Special Offers', ['Discounts', 'Bundle Deals']),
          ],
        );
      case 1: // Ev Dekorasyon
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _menuSection('Living Room', ['Sofas', 'Tables', 'Lighting']),
            _menuSection('Kitchen', ['Utensils', 'Storage', 'Decor']),
            _menuSection('Bathroom', ['Towels', 'Accessories']),
          ],
        );
      case 2: // Yatak Odası
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _menuSection('Bedding', ['Sheets', 'Pillows', 'Duvets']),
            _menuSection('Furniture', ['Beds', 'Wardrobes', 'Nightstands']),
            _menuSection('Decor', ['Wall Art', 'Lighting', 'Rugs']),
          ],
        );
      default:
        return Container();
    }
  }

  Widget _menuSection(String title, List<String> items) {
    return MouseRegion(
      onEnter: (_) => _handleMenuHover(_hoveredIndex),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const MostSalesProdcut()),
                  );
                  print('Selected: $item');
                },
                child: Text(item),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
