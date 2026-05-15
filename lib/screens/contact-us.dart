import 'dart:async';

import 'package:eldunya/screens/footer-page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'about-us.dart';

class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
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
                "İletişim",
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset("assets/call_icon_2.png", height: 100, width: 100, fit: BoxFit.cover,),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Müşteri Hizmetleri",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("+(90) 532 161 64 79"),
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset("assets/whatsapp_icon.png", height: 100, width: 100, fit: BoxFit.cover,),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Whatsapp İletişim",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("+(90) 532 161 64 79"),
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset("assets/map_icon.png", height: 100, width: 100, fit: BoxFit.cover,),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Adres",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("İstiklal, Egemen Sk. no:22, 54100 Serdivan/Sakarya"),
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset("assets/email_icon.png", height: 100, width: 100, fit: BoxFit.cover,),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "E-Posta",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("cenk.konar@gmail.com"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 40),
            Container(
              color: Colors.black12,
              margin: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width * 0.1,
              ),
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          alignment: Alignment.topLeft,
                          margin: EdgeInsets.only(left: 20),
                          child: Text(
                            "Bize Ulaşın",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 26,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        TextFormField(
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            hintText: 'Ad Soyad(Gerekli)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            hintText: 'E-Mail(Gerekli)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            hintText: 'Konu(Gerekli)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        SizedBox(height: 40),
                        ElevatedButton(onPressed: () {}, child: Text("Gönder")),
                      ],
                    ),
                  ),
                  SizedBox(width: 30),
                  Expanded(
                    child: Column(
                      children: [
                        TextFormField(
                          maxLines: 4,
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            hintText: 'Mesajınız(Gerekli)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ],
                    ),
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
            FooterPage()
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
