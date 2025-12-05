import 'package:flutter/material.dart';

class PartnerCard extends StatelessWidget {
  final String image;
  final VoidCallback? onTap;

  const PartnerCard({
    required this.image,
    this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 110, //ukuran card portrait
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 6,
              offset: Offset(2, 3),
            ),
          ],
        ),

        //gambar full dalam card
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            image,
            fit: BoxFit.cover,  //gambar memenuhi penuh card
          ),
        ),
      ),
    );
  }
}
