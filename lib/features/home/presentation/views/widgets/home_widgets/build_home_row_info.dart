import 'package:flutter/material.dart';
import 'package:market_hub/core/utils/colors.dart';
import 'package:market_hub/core/utils/text_Styles.dart';
import 'package:market_hub/features/auth/data/data_source/local_user_data_source.dart';

class BuildHomeInfoRow extends StatefulWidget {
  const BuildHomeInfoRow({super.key});

  @override
  State<BuildHomeInfoRow> createState() => _BuildHomeInfoRowState();
}

class _BuildHomeInfoRowState extends State<BuildHomeInfoRow> {
  bool isSearching = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      transitionBuilder: (child, animation) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: child.key == const ValueKey("searchField")
                ? const Offset(1.0, 0.0) // يدخل من اليمين
                : const Offset(-1.0, 0.0), // يخرج للشمال
            end: Offset.zero,
          ).animate(animation),
          child: child,
        );
      },
      child: isSearching
          ? _buildSearchField()
          : _buildNormalRow(),
    );
  }

  // ================= ROW ==================
  Widget _buildNormalRow() {
    return Row(
      key: const ValueKey("normalRow"),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(
          maxRadius: 30,
          backgroundColor: Colors.grey,
          child: Icon(Icons.perm_identity_sharp),
        ),
        const SizedBox(width: 9),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            Text("Hi, ${myBox!.get("name")}", style: TextStyles.semiBold16),
            Text(
              "Let's go shopping",
              style: TextStyles.semiBold11.copyWith(
                color: AppColors.darkGreyColor,
              ),
            ),
          ],
        ),
        const Spacer(),
        IconButton(
          onPressed: () {
            setState(() {
              isSearching = true;
            });
          },
          icon: const Icon(Icons.manage_search_rounded, size: 33),
        ),
      ],
    );
  }

  // ============ SEARCH FIELD =============
  Widget _buildSearchField() {
    return TextFormField(
      key: const ValueKey("searchField"),
      decoration: InputDecoration(
        hintText: "Search...",
        prefixIcon: const Icon(Icons.search),
        suffixIcon: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            setState(() {
              isSearching = false;
            });
          },
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}
