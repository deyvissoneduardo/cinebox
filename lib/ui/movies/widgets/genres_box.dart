import 'package:cinebox/ui/core/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GenresBox extends ConsumerStatefulWidget {
  const GenresBox({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _GenresBoxState();
}

class _GenresBoxState extends ConsumerState<GenresBox> {
  final selectedGenre = ValueNotifier(0);
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 25,
      child: ListView.builder(
        itemCount: 10,
        padding: EdgeInsets.only(left: 16),
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () => selectedGenre.value = index,
            borderRadius: BorderRadius.circular(20),
            child: ValueListenableBuilder(
              valueListenable: selectedGenre,
              builder: (context, value, child) {
                return Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  margin: EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: value == index
                        ? AppColors.redColor
                        : AppColors.darkGrey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Item $index',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
