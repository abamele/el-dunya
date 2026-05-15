import 'dart:async';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:eldunya/screens/footer-page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'about-us.dart';
import 'contact-us.dart';
import 'most-product-sales-details.dart';

class MostSalesProdcut extends StatefulWidget {
  const MostSalesProdcut({super.key});

  @override
  State<MostSalesProdcut> createState() => _MostSalesProdcutState();
}

class _MostSalesProdcutState extends State<MostSalesProdcut> {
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

  final List<String> items = [
    'En Düşük Fiyat',
    'En Yüksek Fiyat',
    'Yeni Gelenler',
    'Yeni Gelenler',
  ];
  String? selectedValue;

  @override
  void dispose() {
    _hoverTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount = screenWidth > 600
        ? 4
        : 2; // Tablet için 3 sütun, diğerleri için 2 sütun
    // Tablet için daha geniş, diğerleri için dengeli boyut oranı
    double aspectRatio = screenWidth > 600 ? 0.6 : 0.43;
    return Scaffold(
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
              margin: EdgeInsets.only(left: 60, right: 60),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        alignment: Alignment.topLeft,
                        margin: EdgeInsets.all(20),
                        child: Text(
                          "24 Ürün bulundu",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Container(
                        alignment: Alignment.topLeft,
                        margin: EdgeInsets.all(20),
                        child: Row(
                          children: [
                            Text(
                              "Sırala:",
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 20,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(width: 10,),
                            DropdownButtonHideUnderline(
                              child: DropdownButton2<String>(
                                isExpanded: true,
                                hint: const Row(
                                  children: [
                                    Icon(
                                      Icons.list,
                                      size: 16,
                                      color: Colors.grey,
                                    ),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Önerilen',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                items: items
                                    .map((String item) => DropdownMenuItem<String>(
                                  value: item,
                                  child: Text(
                                    item,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ))
                                    .toList(),
                                value: selectedValue,
                                onChanged: (String? value) {
                                  setState(() {
                                    selectedValue = value;
                                  });
                                },
                                buttonStyleData: ButtonStyleData(
                                  height: 50,
                                  width: 160,
                                  padding: const EdgeInsets.only(left: 14, right: 14),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: Colors.black26,
                                    ),
                                    //color: Colors.redAccent,
                                  ),
                                ),
                                iconStyleData: const IconStyleData(
                                  icon: Icon(
                                    Icons.arrow_forward_ios_outlined,
                                  ),
                                  iconSize: 14,
                                  iconEnabledColor: Colors.grey,
                                  iconDisabledColor: Colors.grey,
                                ),
                                dropdownStyleData: DropdownStyleData(
                                  maxHeight: 200,
                                  width: 200,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    //color: Colors.redAccent,
                                  ),
                                  offset: const Offset(-20, 0),
                                  scrollbarTheme: ScrollbarThemeData(
                                    radius: const Radius.circular(40),
                                    thickness: MaterialStateProperty.all<double>(6),
                                    thumbVisibility: MaterialStateProperty.all<bool>(true),
                                  ),
                                ),
                                menuItemStyleData: const MenuItemStyleData(
                                  height: 40,
                                  padding: EdgeInsets.only(left: 14, right: 14),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  GridView.builder(
                    itemCount: 24,
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        childAspectRatio: aspectRatio,
                        crossAxisSpacing: 1,
                        mainAxisSpacing: 1),
                    itemBuilder: (context, index) {
                      double imageWidth =
                          MediaQuery.of(context).size.width * 0.4;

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
                                      "assets/tablo_1.png",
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
                ],
              ),
            ),
            SizedBox(height: 40,),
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
