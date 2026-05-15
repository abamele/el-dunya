import 'dart:async';

import 'package:eldunya/screens/footer-page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'contact-us.dart';

class AboutUs extends StatefulWidget {
  const AboutUs({super.key});

  @override
  State<AboutUs> createState() => _AboutUsState();
}

class _AboutUsState extends State<AboutUs> {
  bool _isHovering = false;

  int _hoveredIndex = -1;
  // Add this to your state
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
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
            SizedBox(height: 20),
            Container(
              alignment: Alignment.topLeft,
              margin: EdgeInsets.only(left: 20),
              child: Text(
                "Hakkımızda",
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 36,
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(height: 20),
            Divider(),
            SizedBox(height: 40),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hanımdan Halka; kadınların el emeğiyle ürettikleri benzersiz ürünleri sergileyebileceği ve satabileceği, toplumsal sorumluluk bilinciyle hareket eden bir pazaryeri platformudur. Kuruluş amacı, kadınların ekonomik hayatta daha aktif rol alabilmelerini sağlamak, el sanatları ve yerel üretimin değerini arttırmaya katkıda bulunmaktır.",
                    style: TextStyle(fontSize: 20),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Platform, kadın girişimcilerin ve zanaatkârların, emeklerinin karşılığını alabilecekleri, sürdürülebilir ve adil bir ticaret ortamı sunmayı hedeflemektedir. Hanımdan Halka olarak, yalnızca ekonomik fayda sağlamayı değil, aynı zamanda toplumsal kalkınmaya ve kadınların güçlenmesine katkıda bulunmayı da ilke edinmiş bulunmaktayız.",
                    style: TextStyle(fontSize: 20),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Sosyal sorumluluk bilinciyle hareket eden Hanımdan Halka, üretim süreçlerinde sürdürülebilirlik ilkesini gözetmekte, çevre dostu ve etik ticaret yöntemlerini teşvik etmektedir. Her satışın, kadınların yaşamlarında somut bir fark yaratacağına olan inancımızla, kadınların güçlenmesi ve toplumsal cinsiyet eşitliğine katkı sağlanması amacıyla çalışmaktayız.",
                    style: TextStyle(fontSize: 20),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Hanımdan Halka, sadece bir pazaryeri değil, aynı zamanda bir değişim platformudur. El emeğiyle üretilmiş ürünler üzerinden gerçekleştirilen her alışveriş, bir kadının ekonomiye katılımını güçlendirecek, ona yeni fırsatlar yaratacak ve toplumsal yapının daha eşitlikçi bir hale gelmesine katkı sağlayacaktır.",
                    style: TextStyle(fontSize: 20),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Emekçi kadınların emeklerinin değerlenmesi için attığımız ilk adımlar, bundan sonra daha da büyüyerek devam edecek.",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            Divider(),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Güvenli Alışveriş",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset("assets/security_icon.png", height: 70, width: 70, fit: BoxFit.cover,),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("256bit SSL sertifikası ile güvendesiniz."),
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Hızlı Teslimat",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset("assets/camion_icon.png", height: 70, width: 70, fit: BoxFit.cover,),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Anlaşmalı kargo şirketleri için geçerlidir."),
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Müşteri Hizmetleri",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset("assets/call_icon.png", height: 70, width: 70, fit: BoxFit.cover,),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Bize Ulaşın +(90) 532 161 64 79"),
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Kolay İade",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset("assets/box_icon.png", height: 70, width: 70, fit: BoxFit.cover,),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Koşulsuz 14 Gün İçerisinde İade Edebilirsiniz."),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Divider(),
            SizedBox(height: 30),
            FooterPage(),
          ],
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
                onTap: () => print('Selected: $item'),
                child: Text(item),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
