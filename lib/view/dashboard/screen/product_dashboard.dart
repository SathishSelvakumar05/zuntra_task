
import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../widget/product_widget.dart';

class ProductDashboard extends StatefulWidget {
  const ProductDashboard({super.key});

  @override
  State<ProductDashboard> createState() => _ProductDashboardState();
}

class _ProductDashboardState extends State<ProductDashboard>
    with TickerProviderStateMixin {
  final PageController bannerController =
  PageController(viewportFraction: .86);

  int currentBanner = 0;
  int selectedBottom = 0;
  int cartCount = 0;

  late AnimationController glowController;
  late AnimationController floatingController;

  final List<Map<String, dynamic>> products = [
    {
      "name": "Nike Air Max",
      "price": "₹2,999",
      "image":
      "https://images.unsplash.com/photo-1542291026-7eec264c27ff"
    },
    {
      "name": "Apple Watch",
      "price": "₹8,499",
      "image":
      "https://images.unsplash.com/photo-1523275335684-37898b6baf30"
    },
    {
      "name": "Headphones",
      "price": "₹1,599",
      "image":
      "https://images.unsplash.com/photo-1505740420928-5e560c06d30e"
    },
    {
      "name": "Backpack",
      "price": "₹1,299",
      "image":
      "https://images.unsplash.com/photo-1553062407-98eeb64c6a62"
    },
  ];

  final List<String> banners = [
    "https://images.unsplash.com/photo-1523381210434-271e8be1f52b",
    "https://images.unsplash.com/photo-1523381210434-271e8be1f52b",
    "https://images.unsplash.com/photo-1523381210434-271e8be1f52b",

  ];

  final List<Map<String, dynamic>> categories = [
    {"icon": Icons.checkroom, "name": "Fashion"},
    {"icon": Icons.sports_esports, "name": "Gaming"},
    {"icon": Icons.watch, "name": "Watches"},
    {"icon": Icons.phone_android, "name": "Mobiles"},
    {"icon": Icons.laptop, "name": "Laptop"},
    {"icon": Icons.sports_basketball, "name": "Sports"},
  ];
  final TextEditingController searchController =
  TextEditingController();

  List<Map<String, dynamic>> filteredProducts = [];
  void searchProducts(String query) {
    final results = products.where((product) {
      final name =
      product['name'].toString().toLowerCase();

      return name.contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredProducts = results;
    });
  }

  @override
  void initState() {
    super.initState();
    filteredProducts = List.from(products);
    glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    floatingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    Timer.periodic(const Duration(seconds: 4), (timer) {
      if (bannerController.hasClients) {
        currentBanner++;

        if (currentBanner >= banners.length) {
          currentBanner = 0;
        }

        bannerController.animateToPage(
          currentBanner,
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    glowController.dispose();
    floatingController.dispose();
    bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      bottomNavigationBar: modernBottomBar(),

      body: Stack(
        children: [
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverAppBar(
                pinned: false,
                expandedHeight: 180,
                elevation: 0,
                backgroundColor: Colors.transparent,
                flexibleSpace: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xffFFD600),
                        Color(0xfffff176),
                      ],
                    ),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(35),
                    ),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: SingleChildScrollView(
                        physics: NeverScrollableScrollPhysics(),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                const Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Deliver in",
                                      style: TextStyle(
                                        fontSize: 16,
                                      ),
                                    ),
                                    // SizedBox(height: 5),
                                    Text(
                                      "8 Minutes",
                                      style: TextStyle(
                                        fontWeight:
                                        FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ],
                                ),

                                AnimatedBuilder(
                                  animation: glowController,
                                  builder: (_, child) {
                                    return Container(
                                      padding:
                                      const EdgeInsets.all(3),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            blurRadius:
                                            20 *
                                                glowController
                                                    .value,
                                            color: Colors.orange
                                                .withOpacity(.5),
                                          )
                                        ],
                                      ),
                                      child: child,
                                    );
                                  },
                                  child: const CircleAvatar(
                                    radius: 20,
                                    backgroundImage: NetworkImage(
                                      "https://i.pravatar.cc/300",
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),

                            Hero(
                              tag: "search",
                              child: Material(
                                color: Colors.transparent,
                                child: Container(
                                  height: 58,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                    BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 20,
                                        color: Colors.black
                                            .withOpacity(.08),
                                      )
                                    ],
                                  ),
                                  child:  TextField(
                                    controller: searchController,
                                    onChanged: searchProducts,
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      prefixIcon:
                                      Icon(Icons.search),
                                      suffixIcon:
                                      Icon(Icons.mic),
                                      hintText:
                                      "Search products...",
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: SizedBox(
                  height: 250,
                  child: PageView.builder(
                    controller: bannerController,
                    itemCount: banners.length,
                    onPageChanged: (value) {
                      setState(() {
                        currentBanner = value;
                      });
                    },
                    itemBuilder: (context, index) {
                      double scale =
                      currentBanner == index ? 1 : .92;

                      return TweenAnimationBuilder(
                        duration:
                        const Duration(milliseconds: 500),
                        tween:
                        Tween<double>(begin: scale, end: scale),
                        builder: (_, value, child) {
                          return Transform.scale(
                            scale: value,
                            child: child,
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 18,
                          ),
                          decoration: BoxDecoration(
                            borderRadius:
                            BorderRadius.circular(30),
                            image: DecorationImage(
                              image:
                              NetworkImage(banners[index]),
                              fit: BoxFit.cover,
                            ),
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 25,
                                offset: const Offset(0, 10),
                                color: Colors.black
                                    .withOpacity(.18),
                              )
                            ],
                          ),
                          child: Stack(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(30),
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      Colors.black
                                          .withOpacity(.7),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                              const Positioned(
                                left: 25,
                                bottom: 25,
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "MEGA SALE",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight:
                                        FontWeight.bold,
                                        fontSize: 32,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      "UP TO 70% OFF",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 20,
                    top: 10,
                    bottom: 15,
                  ),
                  child: Text(
                    "Explore Categories",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (_, index) {
                      final item = categories[index];

                      return TweenAnimationBuilder(
                        duration: Duration(
                            milliseconds: 500 + index * 120),
                        tween: Tween<double>(
                          begin: 0,
                          end: 1,
                        ),
                        builder: (_, value, child) {
                          return Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset:
                              Offset(50 * (1 - value), 0),
                              child: child,
                            ),
                          );
                        },
                        child: Container(
                          width: 95,
                          margin:
                          const EdgeInsets.only(left: 18),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.white,
                                Colors.grey.shade100,
                              ],
                            ),
                            borderRadius:
                            BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 15,
                                color: Colors.black
                                    .withOpacity(.05),
                              )
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment:
                            MainAxisAlignment.center,
                            children: [
                              TweenAnimationBuilder(
                                tween: Tween<double>(
                                    begin: .8, end: 1),
                                duration: Duration(
                                    milliseconds:
                                    800 + index * 200),
                                curve: Curves.elasticOut,
                                builder: (_, value, child) {
                                  return Transform.scale(
                                    scale: value,
                                    child: child,
                                  );
                                },
                                child: CircleAvatar(
                                  radius: 28,
                                  backgroundColor:
                                  Colors.yellow.shade100,
                                  child: Icon(
                                    item['icon'],
                                    size: 30,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                item['name'],
                                style: const TextStyle(
                                  fontWeight:
                                  FontWeight.w600,
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    "Trending Products",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                ),
              ),

              SliverPadding(
                padding:
                const EdgeInsets.symmetric(horizontal: 18),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                        (context, index) {
                      final product = filteredProducts[index];
                      return ProductCard(
                        product: product,
                        index: index,
                        onAdd: () {
                          setState(() {
                            cartCount++;
                          });
                        },
                      );
                    },
                    childCount: filteredProducts.length,
                  ),
                  gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: width > 700 ? 4 : 2,
                    childAspectRatio: .62,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                ),
              ),

              const SliverToBoxAdapter(
                child: SizedBox(height: 150),
              ),
            ],
          ),

          AnimatedPositioned(
            duration: const Duration(milliseconds: 500),
            curve: Curves.elasticOut,
            bottom: cartCount > 0 ? 90 : -130,
            left: 20,
            right: 20,
            child: AnimatedBuilder(
              animation: floatingController,
              builder: (_, child) {
                return Transform.translate(
                  offset: Offset(
                    0,
                    sin(floatingController.value * 2 * pi) *
                        3,
                  ),
                  child: child,
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Colors.black,
                      Color(0xff2C2C2C),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 25,
                      offset: const Offset(0, 10),
                      color: Colors.black.withOpacity(.3),
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding:
                          const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white
                                .withOpacity(.12),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.shopping_bag,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Text(
                          "$cartCount items added",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight:
                            FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                      ],
                    ),
                    const Text(
                      "View Cart →",
                      style: TextStyle(
                        color: Colors.yellow,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget modernBottomBar() {
    final items = [
      Icons.home_rounded,
      Icons.favorite_rounded,
      Icons.shopping_cart_rounded,
      Icons.person_rounded,
    ];

    return Container(
      height: 80,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            blurRadius: 25,
            color: Colors.black.withOpacity(.08),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          bool selected = selectedBottom == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedBottom = index;
              });
            },
            child: AnimatedContainer(
              duration:
              const Duration(milliseconds: 350),
              padding: EdgeInsets.all(
                selected ? 14 : 10,
              ),
              decoration: BoxDecoration(
                gradient: selected
                    ? const LinearGradient(
                  colors: [
                    Color(0xffFFD600),
                    Colors.orange,
                  ],
                )
                    : null,
                shape: BoxShape.circle,
              ),
              child: Icon(
                items[index],
                color: selected
                    ? Colors.black
                    : Colors.grey,
                size: selected ? 30 : 26,
              ),
            ),
          );
        }),
      ),
    );
  }
}