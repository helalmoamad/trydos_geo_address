import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import '../constants/color_constants.dart';

class CustomDropDownButton extends StatelessWidget {
  final List<String> items;
  final Function()? onTapSuffixIcon;
  final String lable;
  final String selectedItem;
  final IconData suffixIcon;
  final Function(String?)? onChanged;
  final String? Function(String?)? validator;

  const CustomDropDownButton({
    super.key,
    required this.items,
    required this.lable,
    this.onChanged,
    required this.selectedItem,
    this.validator,
    this.onTapSuffixIcon,
    required this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownSearch<String>(
      popupProps: const PopupPropsMultiSelection.menu(
        showSelectedItems: true,
        showSearchBox: true,
      ),
      items: items,
      dropdownDecoratorProps: DropDownDecoratorProps(
        dropdownSearchDecoration: InputDecoration(
          labelText: lable,
          labelStyle: const TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.bold,
            fontFamily: 'Tajawal',
            fontSize: 14,
          ),
        ),
      ),
      validator: validator,
      dropdownButtonProps: DropdownButtonProps(
        isVisible: true,
        icon: InkWell(
          onTap: onTapSuffixIcon,
          child: Icon(
            suffixIcon,
            size: 20,
          ),
        ),
      ),
      onChanged: onChanged,
      selectedItem: selectedItem,
    );
  }
}
