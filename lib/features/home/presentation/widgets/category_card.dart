import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vsflutter/core/constants/app_colors.dart';

class CategoryCard extends StatefulWidget {
  final  String imageUrl ;
  final Color color;
  const CategoryCard({super.key, required this.imageUrl, required this.color});

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70.h,
      width: 45.w,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: widget.color),
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: Image.network(widget.imageUrl,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
