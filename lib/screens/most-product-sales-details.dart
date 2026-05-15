import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../responsives/responsive.dart';
import '../widgets/text-widget.dart';
import 'about-us.dart';
import 'contact-us.dart';
import 'footer-page.dart';

class MostProductSalesDetails extends StatefulWidget {
  MostProductSalesDetails({super.key});

  @override
  State<MostProductSalesDetails> createState() =>
      _MostProductSalesDetailsState();
}

class _MostProductSalesDetailsState extends State<MostProductSalesDetails>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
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
  List txt = [
    "Ürün Bilgileri",
    "Yorumlar",
    "Kargo ve Teslimat",
    "İade ve İptal",
  ];
  final ValueNotifier<int> selectButton = ValueNotifier<int>(0);

  bool _isLoading = false;
  int _selectedIndex = 0;
  int _imageIndex = 0;
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  bool _showHomePage = false;
  double _mainPageOpacity = 1.0; // Opacity for main content
  bool isDrawerOpen = false;
  double rating = 3.5;
  final TextEditingController _quantityController = TextEditingController();
  double unitPrice = 1920.0; // Varsayılan ürün birim fiyatı
  double totalAmount = 1920.0; // Başlangıç toplam fiyatı
  // Seçili boyut
  String _selectedSize = 'Standart (2.00 m)';
  final List<String> _sizes = ['Standart (2.00 m)', 'Büyük (2.40 m)'];
  final Map<String, double> _sizePrices = {
    'Standart (2.00 m)': 1920.0,
    'Büyük (2.40 m)': 2105.0,
  };

  List<String> imageUrls = [
    "https://www.kevserinmutfagi.com/wp-content/uploads/2020/02/kabune3-600x400.jpg",
    "https://cdn.yemek.com/mnresize/1250/833/uploads/2023/01/kusursuz-izmir-kofte-yemekcom.jpg",
    "https://cdn.yemek.com/mnresize/1250/833/uploads/2016/09/kozalak-manti-asama-10.jpg",
    // Diğer resim URL'leri buraya ekleyin
  ];

  List<String> text = ["S", "M", "L", "XL", "2XL", "3XL"];

  int currentIndex = 0;
  PageController _pageController = PageController();

  void _previousImage() {
    if (currentIndex > 0) {
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void toggleDrawer() {
    setState(() {
      if (isDrawerOpen) {
        _controller.reverse();
      } else {
        _controller.forward();
      }
      isDrawerOpen = !isDrawerOpen;
    });
  }

  void _calculateTotal(String value) {
    int quantity = int.tryParse(value) ?? 1; // Varsayılan 1 adet
    if (quantity < 1) {
      quantity = 1; // Adet 1'den düşük olamaz
      _quantityController.text = '1'; // 1 olarak sabitler
      _quantityController.selection = TextSelection.fromPosition(
        TextPosition(offset: _quantityController.text.length),
      );
    }
    setState(() {
      totalAmount = unitPrice * quantity;
    });
  }

  void _updateUnitPrice(String selectedSize) {
    setState(() {
      // Seçilen boyuta göre birim fiyatı güncelle
      unitPrice = _sizePrices[selectedSize]!;
      _quantityController.text = '1'; // Adedi 1'e sıfırla
      totalAmount = unitPrice; // Toplam fiyatı güncelle
    });
  }

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _offsetAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0), // Starts outside the screen (right side)
      end: const Offset(0.0, 0.0), // Ends fully visible on the screen
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    // Başlangıçta adet 1 olarak ayarlanır
    _quantityController.text = '1';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Responsive(
        mobile: Container(),
        tablet: Container(),
        desktop: SingleChildScrollView(
          child: SafeArea(
            child: Column(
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
                              child: Image.asset("assets/hand-earth.png"),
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
                                      fontSize: 18, fontWeight: FontWeight.bold),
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
                                      fontSize: 18, fontWeight: FontWeight.bold),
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
                                      fontSize: 18, fontWeight: FontWeight.bold),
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
                          child: _isHovering ? _getMenuContent(_hoveredIndex) : null,
                        ),
                      ),
                      // Extra info text
                      SizedBox(height: 10),
                      Center(
                        child: Text(
                          "Türkiye’de eldunya.com üzerinden şu an için alışveriş yapalirsiniz.",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                      Center(child: Text("Daha fazla bilgi edinin.")),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.1,
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: 25, top: 15),
                            width: 100,
                            child: ListView.builder(
                              itemCount: 3,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder:
                                  (BuildContext context, int i) => MouseRegion(
                                    onEnter: (_) {
                                      if (_imageIndex != i) {
                                        setState(() {
                                          _imageIndex = i;
                                        });
                                      }
                                    },
                                    onExit: (_) {},
                                    child: Padding(
                                      padding: EdgeInsets.all(4.0),
                                      child: Image.asset(
                                        "assets/tablo_1.png",
                                        height: 80,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                            ),
                          ),
                          Expanded(
                            flex: 4,
                            child: SizedBox(
                              height: MediaQuery.of(context).size.height * 0.7,
                              child: PageView.builder(
                                itemCount: 3,
                                controller: _pageController,
                                onPageChanged: (int index) {
                                  setState(() {
                                    currentIndex = index;
                                  });
                                },
                                itemBuilder: (BuildContext context, int index) {
                                  return Container(
                                    margin: EdgeInsets.all(15),
                                    child: Image.asset(
                                      "assets/tablo_1.png",
                                      fit: BoxFit.fill,
                                    ),
                                    //Image.network(imageUrls[index],),
                                  );
                                },
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            flex: 4,
                            child: Container(
                              margin: EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 40),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        child: Text(
                                          "CENKDEKOR",
                                          style: TextStyle(
                                            fontSize: 20,
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        child: Text(
                                          "Stok Kodu: OZV235",
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.grey,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 15),
                                  Text(
                                    "CENKDEKOR Otilie Kanvas Tablo - Siyah / Krem - 120x90 cm",
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Colors.grey,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 15),
                                  Text(
                                    "\$2.499 TL",
                                    style: TextStyle(
                                      fontSize: 17,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                  Text(
                                    "\$2.124,15 TL",
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  /*SizedBox(height: 20),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                    children: [
                                      Text(
                                        "Numara/Beden Seç",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold
                                        ),
                                      ),
                                      InkWell(
                                        child: Row(
                                          children: [
                                            Icon(CupertinoIcons.arrow_left_right_square),
                                            Text(
                                              "Beden/Numara Rehberi",
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.black,
                                                  fontWeight: FontWeight.bold
                                              ),
                                            ),
                                          ],
                                        ),
                                        onTap: (){},
                                      ),
                                    ],
                                  ),*/
                                  /*SizedBox(height: 20),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children:
                                          text
                                              //widget.productModel.productImage!
                                              .asMap()
                                              .entries
                                              .map((entry) {
                                                final int index = entry.key;
                                                final String item = entry.value;

                                                return filtreTextWidget(index, item);
                                              })
                                              .toList(),
                                    ),
                                  ),*/
                                  SizedBox(height: 30),
                                  Container(
                                    width: MediaQuery.of(context).size.width * 0.3,
                                    height: 55,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.black,
                                      ),
                                      child: Text(
                                        "Sepete Ekle",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      onPressed: () async {
                                        // Open the end drawer
                                        toggleDrawer();
                                        /*if (selectButton.value.isEmpty) {
                                                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                                                  content: Text("Size required."),
                                                                  backgroundColor: Colors.red,
                                                                ));
                                                                return;
                                                              } else {
                                                                final QuerySnapshot querySnapshot = await FirebaseFirestore
                                                                    .instance
                                                                    .collection('Carts')
                                                                    .doc("2FLksUcGKSXs9g3pq4MM")
                                                                    .collection("YourCarts")
                                                                    .where('productId',
                                                                    isEqualTo: widget.productModel.productId)
                                                                    .get();
                                                                if (querySnapshot.docs.isEmpty) {
                                                                  setState(() {
                                                                    _isLoading = true;
                                                                  });

                                                                  Future.delayed(Duration(seconds: 3), () async {
                                                                    cartProduct.addCartData(
                                                                        productId: widget.productModel.productId,
                                                                        productImage: widget.productModel.productImage,
                                                                        productDescription:
                                                                        widget.productModel.productDescription,
                                                                        productOriginalPrice:
                                                                        widget.productModel.productOriginalPrice,
                                                                        isChecked: true,
                                                                        orderQte: 1,
                                                                        selectedSize: selectButton.value,
                                                                        totalUnit: widget.productModel.totalUnit);
                                                                    _isLoading = false;
                                                                  }).then((value) async {
                                                                    // Open the end drawer
                                                                    Scaffold.of(context).openEndDrawer();
                                                                  });
                                                                } else {
                                                                  Fluttertoast.showToast(
                                                                    msg: "this product already exist",
                                                                  );
                                                                }
                                                              }*/
                                      },
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Container(
                                    width: MediaQuery.of(context).size.width * 0.3,
                                    height: 55,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                          color: Colors.black,
                                        ), // Black border
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Favori",
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Icon(CupertinoIcons.heart),
                                        ],
                                      ),
                                      onPressed: () async {
                                        // Open the end drawer
                                        toggleDrawer();
                                        /*if (selectButton.value.isEmpty) {
                                                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                                                  content: Text("Size required."),
                                                                  backgroundColor: Colors.red,
                                                                ));
                                                                return;
                                                              } else {
                                                                final QuerySnapshot querySnapshot = await FirebaseFirestore
                                                                    .instance
                                                                    .collection('Carts')
                                                                    .doc("2FLksUcGKSXs9g3pq4MM")
                                                                    .collection("YourCarts")
                                                                    .where('productId',
                                                                    isEqualTo: widget.productModel.productId)
                                                                    .get();
                                                                if (querySnapshot.docs.isEmpty) {
                                                                  setState(() {
                                                                    _isLoading = true;
                                                                  });

                                                                  Future.delayed(Duration(seconds: 3), () async {
                                                                    cartProduct.addCartData(
                                                                        productId: widget.productModel.productId,
                                                                        productImage: widget.productModel.productImage,
                                                                        productDescription:
                                                                        widget.productModel.productDescription,
                                                                        productOriginalPrice:
                                                                        widget.productModel.productOriginalPrice,
                                                                        isChecked: true,
                                                                        orderQte: 1,
                                                                        selectedSize: selectButton.value,
                                                                        totalUnit: widget.productModel.totalUnit);
                                                                    _isLoading = false;
                                                                  }).then((value) async {
                                                                    // Open the end drawer
                                                                    Scaffold.of(context).openEndDrawer();
                                                                  });
                                                                } else {
                                                                  Fluttertoast.showToast(
                                                                    msg: "this product already exist",
                                                                  );
                                                                }
                                                              }*/
                                      },
                                    ),
                                  ),
                                  SizedBox(height: 15),
                                  Center(
                                    child: Text(
                                      "Yarın Kargoda!",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 20),
                                  Image.asset(
                                    "assets/Screenshot 2025-07-26.png",
                                    width: double.infinity,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: MediaQuery.of(context).size.width * 0.0,
                        ),
                        child: Row(
                          children: [
                            Expanded(child: filtreProductDetailsWidget(0, txt[0])),
                            Expanded(child: filtreProductDetailsWidget(1, txt[1])),
                            Expanded(child: filtreProductDetailsWidget(2, txt[2])),
                            Expanded(child: filtreProductDetailsWidget(3, txt[3])),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      ValueListenableBuilder(
                        valueListenable: selectButton,
                        builder: (BuildContext context, int value, Widget? child) {
                          int lastminute = 0;
                          if (value == 0) {
                            lastminute = 1;
                          } else if (value == 1) {
                            lastminute = 2;
                          } else if (value == 2) {
                            lastminute = 3;
                          } else if (value == 3) {
                            lastminute = 4;
                          }
                          return SizedBox(
                            height: 400,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: lastminute,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (BuildContext context, index) {
                                return buildDataTable(lastminute, txt[index]);
                              },
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 40),
                      Container(
                        alignment: Alignment.topLeft,
                        margin: EdgeInsets.only(left: 20),
                        child: Text(
                          "Benzer Ürünler",
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 32,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 420,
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
                                              0.4,
                                          padding: EdgeInsets.all(10),
                                          child: Image.asset(
                                            "assets/AIR+MAX.png",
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
                                    builder: (context) => MostProductSalesDetails(),
                                  ),
                                );
                              },
                            );
                          },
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
                                  Image.asset("assets/starIcon.png", height: 70, width: 70,),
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
                          SizedBox(width: 15,),
                          Expanded(
                            child: Container(
                              child: Column(
                                children: [
                                  Image.asset("assets/icons_5.png", height: 70, width: 70,),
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
                          SizedBox(width: 15,),
                          Expanded(
                            child: Container(
                              child: Column(
                                children: [
                                  Image.asset("assets/icons_2.png", height: 70, width: 70,),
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
                          SizedBox(width: 15,),
                          Expanded(
                            child: Container(
                              child: Column(
                                children: [
                                  Image.asset("assets/icons_4.png", height: 70, width: 70,),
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
                          SizedBox(width: 15,),
                          Expanded(
                            child: Container(
                              child: Column(
                                children: [
                                  Image.asset("assets/icons_3.png", height: 70, width: 70,),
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
                      SizedBox(height: 20,),
                      Image.asset("assets/Screenshot_trait 2025-07-27.png"),
                      SizedBox(height: 40,),
                    ],
                  ),
                ),
                FooterPage()
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _getMenuContent(int index) {
    switch(index) {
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
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: InkWell(
              onTap: () => print('Selected: $item'),
              child: Text(item),
            ),
          )),
        ],
      ),
    );
  }

  Widget filtreProductDetailsWidget(int index, String txt) {
    return ValueListenableBuilder(
      valueListenable: selectButton,
      builder: (BuildContext context, int value, Widget? child) {
        return Container(
          height: 55,
          decoration: BoxDecoration(
            color: value == index ? Colors.white : Colors.black26,
            border: Border.all(
              color: Colors.grey, // Outline border color
              width: 1.0, // Outline border width
            ),
          ),
          child: TextButton(
            child: TextWidget(
              text: txt,
              color: value == index ? Colors.blueAccent : Colors.blueAccent,
              textSize: 16,
              isTile: true,
            ),
            onPressed: () {
              setState(() {
                selectButton.value = index;
              });
            },
          ),
        );
      },
    );
  }

  Widget buildDataTable(int orderInfo, index) {
    /*List ordersDetails = orderInfo["orderDetails"];
    double orderPrice = orderInfo["orderPrice"].runtimeType == int
        ? orderInfo["orderPrice"].toDouble()
        : orderInfo["orderPrice"];*/
    if (orderInfo == 1) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Ürün Özellikleri",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text("Malzeme/Materyal:"), Text("	Kanvas")],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text("Ölçü:"), Text("  120x90 cm")],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text("Renk:"), Text("	Siyah / Krem")],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text("Parça Sayısı:"), Text("	Tek Parça")],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text("Menşei:"), Text("	TÜRKİYE")],
          ),
          SizedBox(height: 15),
          Text(
            "CKDEKOR Otilie Kanvas Tablo, evinizin ve işyerinizin dekorasyonuna uyum sağlayarak, zarif ve farklı bir hava kazandırır.",
          ),
          SizedBox(height: 20),
          Text(
            "Üründe kullanılan dayanıklı ahşap şase sayesinde ısı değişimlerinin neden olduğu esneme söz konusu değildir.",
          ),
          SizedBox(height: 20),
          Text(
            "Kullanım ve Bakım Bilgileri",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Text("• Hafif nemli bez ile temizlenebilir."),
          SizedBox(height: 30),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("• Not:"),
              Text(
                " Bu fiyat perakende satışlar için belirlenmiştir. Toplu alımlar CKDEKOR tarafından incelenecek ve uygun bulunmayan siparişler iptal edilecektir.",
              ),
            ],
          ),
          SizedBox(height: 20),
        ],
      );
    } else if (orderInfo == 2){
      return Container();
    }else if (orderInfo == 3) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Önemli Bilgiler",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Text("• Siparişiniz içinde hazırlık süresi uzayabilecek ürünler olması durumunda, sizi bekletmemek için stokta olan ürünler hızlıca kargoya verilir. Siparişinizdeki diğer ürünler taahhüt ettiğimiz süre içinde temin edilip kargo firmasına teslim edilir."),
          Text("• Sadece Türkiye sınırları içindeki adreslere teslimat yapılmaktadır. KKTC’ye gönderim yapılamamaktadır."),
          Text("• Teslimat durumu ile ilgili daha fazla bilgi almak ve sorularınız için bize buradan ulaşabilirsiniz."),
          Text("• Belirtilen fiyatlar tüketici işlemleri için öngörülmüş olup, 6502 s. Kanun kapsamında kalmayan satın alımlarda Evidea, birden fazla adette ürün alımı olması halinde siparişi iptal etme veya fiyatı güncelleme hakkını saklı tutar."),
          Text("• Teslim süresi kargo şirketinin teslimat hızına bağlı olarak değişebilir ve kargo ücreti ürünün özelliklerine göre değişkenlik gösterir."),
          Text("• Gönderilerdeki hasar veya eksiklik durumunda kargo şirketiyle iletişime geçerek bilgi vermeniz önemlidir."),
          Text("• Ürünlerimizde montaj hizmeti sunulmamaktadır ve tükenen ürünler için sipariş oluşturulmamaktadır."),
          Text("• Teslimat adresi ve fatura adresi ayrı olarak seçilebilir, ancak kargoya verilen siparişlerde adres değişikliği yapılamaz."),
          Text("• Teslimatlar genellikle hafta içi iş günlerinde gerçekleşirken, nadiren hafta sonları da teslimat yapılabilmektedir."),
          Text("• Siparişlerin durumunu hesabınızdan kontrol edebilir ve kargo takip bilgileri için gönderilen bilgilendirme SMS'lerini kullanabilirsiniz."),
          Text("• Kargo ve teslimat süreçleriyle ilgili daha fazla bilgi almak için tıklayınız.")
        ],
      );
    } else if (orderInfo == 4) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("• Yalnızca kargoya teslim edilmeyen siparişlerin iptal işlemi gerçekleştirilebilmektedir. Detaylı bilgiye buradan ulaşabilirsiniz."),
          Text("• İnternet üzerinden yaptığınız alışverişlerinizde ürünleri teslim aldığınız tarihten itibaren 14 gün içinde fikrinizi değiştirebilir ve kolayca iade edebilirsiniz. Daha fazla bilgi için lütfen tıklayınız "),
          Text("• İade talebi oluşturmak için üye girişi yaparak Siparişlerim sayfasından talebinizi bize iletebilirsiniz. Siparişinizi üye girişi yapmadan oluşturduysanız iade talebinizi bize iletmek için tıklayınız ."),
          Text("• İade talebi web üzerinden veya Müşteri İletişim Merkezi’ne ulaşarak açılmış olmalıdır. İade talep kaydı açılmamış siparişlerin iadeleri kabul edilmemektedir."),
          Text("• Kargonuz teslim edildiğinde, ürünün paketinde deformasyon veya ürüne zarar verebilecek bir durum söz konusu ise kargo görevlisiyle beraber paketi açarak ürünlerin durumunu kontrol ediniz. Ürünlerinizde bir hasar gördüğünüz takdirde, kargo yetkilisinden tutanak tutmasını isteyiniz ve paketi teslim almayınız. Tutanak tutulan ürünler kargo tarafından firmamıza ulaştırılır ve kontrol sonrasında iade işlemleriniz başlatılır."),
          Text("•İade Politikamız hakkında daha fazla bilgiye buradan ulaşabilirsiniz.")
        ],
      );
    } else{
      return Container();
    }
  }

}
