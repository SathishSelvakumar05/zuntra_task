import 'package:flutter/material.dart';

class ProductCard extends StatefulWidget {
  final Map<String, dynamic> product;
  final int index;
  final VoidCallback onAdd;

  const ProductCard({
    super.key,
    required this.product,
    required this.index,
    required this.onAdd,
  });

  @override
  State<ProductCard> createState() =>
      _ProductCardState();
}

class _ProductCardState extends State<ProductCard>
    with SingleTickerProviderStateMixin {
  bool liked = false;
  bool added = false;

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, child) {
        return Opacity(
          opacity: controller.value,
          child: Transform.translate(
            offset:
            Offset(0, 80 * (1 - controller.value)),
            child: child,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
          BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              offset: const Offset(0, 8),
              color: Colors.black.withOpacity(.06),
            )
          ],
        ),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Hero(
                    tag: widget.product['image'],
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius:
                        const BorderRadius.vertical(
                          top: Radius.circular(28),
                        ),
                        image: DecorationImage(
                          image: NetworkImage(
                              widget.product['image']),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 15,
                    left: 15,
                    child: Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color:
                        Colors.white.withOpacity(.2),
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "30% OFF",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 12,
                    right: 12,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          liked = !liked;
                        });
                      },
                      child: AnimatedScale(
                        scale: liked ? 1.3 : 1,
                        duration:
                        const Duration(milliseconds: 300),
                        curve: Curves.elasticOut,
                        child: CircleAvatar(
                          backgroundColor:
                          Colors.white,
                          child: Icon(
                            liked
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Text(
                        widget.product['price'],
                        style: const TextStyle(
                          color: Colors.orange,
                          fontWeight:
                          FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.star,
                        color: Colors.orange,
                        size: 18,
                      ),
                      const Text("4.8")
                    ],
                  ),
                  const SizedBox(height: 15),

                  AnimatedSwitcher(
                    duration:
                    const Duration(milliseconds: 350),
                    transitionBuilder:
                        (child, animation) {
                      return ScaleTransition(
                        scale: animation,
                        child: child,
                      );
                    },
                    child: added
                        ? Container(
                      key: const ValueKey(1),
                      height: 48,
                      decoration: BoxDecoration(
                        gradient:
                        const LinearGradient(
                          colors: [
                            Colors.green,
                            Colors.teal,
                          ],
                        ),
                        borderRadius:
                        BorderRadius.circular(
                            16),
                      ),
                      child: const Center(
                        child: Text(
                          "Added ✓",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),
                    )
                        : GestureDetector(
                      key: const ValueKey(2),
                      onTap: () {
                        setState(() {
                          added = !added;
                        });

                        widget.onAdd();
                      },
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          gradient:
                          const LinearGradient(
                            colors: [
                              Color(0xffFFD600),
                              Colors.orange,
                            ],
                          ),
                          borderRadius:
                          BorderRadius
                              .circular(16),
                        ),
                        child: const Center(
                          child: Text(
                            "Add to Cart",
                            style: TextStyle(
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}