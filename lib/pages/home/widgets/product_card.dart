import 'package:flutter/material.dart';
import 'package:furnitures_app/data.dart';
import 'package:furnitures_app/pages/details/details_page.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final GlobalKey catListKey;
  final int selectedCat;

  const ProductCard({
    super.key,
    required this.product,
    required this.catListKey,
    required this.selectedCat,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 15),
      child: InkWell(
        borderRadius: const BorderRadius.all(Radius.circular(15.0)),
        onTap: () {
          final offset = (catListKey.currentContext!.findRenderObject()
                  as RenderBox)
              .localToGlobal(Offset.zero);
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation1, animation2) => DetailsPage(
                  selectedCat: selectedCat, catListOffset: offset),
              transitionDuration: const Duration(milliseconds: 150),
              transitionsBuilder: (_, a, __, c) =>
                  FadeTransition(opacity: a, child: c),
            ),
          );
        },
        child: Container(
          width: 180,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(
              Radius.circular(15.0),
            ),
            color: product.color,
          ),
          child: Center(
            child: Image.asset(
              product.image,
            ),
          ),
        ),
      ),
    );
  }
}
