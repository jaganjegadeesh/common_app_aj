// Flutter imports:
import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Project imports:
import '/theme/theme.dart';

class FormFields extends StatefulWidget {
  final TextEditingController? controller;
  final void Function(String value)? onChanged;
  final String? label;
  final String? fLabel;
  final String? hintText;
  final Widget? suffix;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final void Function()? onTap;
  final bool? readOnly;
  final Color? fillColor;
  final int? maxLines;
  final String? Function(String? input)? valid;
  final TextInputType? keyboardType;
  final bool? enabled;
  final TextInputAction? action;
  final String? value;
  final List<TextInputFormatter>? inputFormatters;
  final bool? obsecureText;
  final bool? autofocus;
  final void Function()? labelAction;
  final int? maxLength;
  final bool? isRequired;
  final EdgeInsetsGeometry? contentPadding;
  final bool? isDense;
  final TextStyle? style;

  const FormFields({
    super.key,
    this.controller,
    this.onChanged,
    this.label,
    this.fLabel,
    this.hintText,
    this.suffix,
    this.suffixIcon,
    this.prefixIcon,
    this.onTap,
    this.readOnly,
    this.fillColor,
    this.maxLines,
    this.valid,
    this.keyboardType,
    this.enabled,
    this.action,
    this.value,
    this.inputFormatters,
    this.obsecureText,
    this.autofocus,
    this.labelAction,
    this.maxLength,
    this.isRequired,
    this.contentPadding,
    this.isDense,
    this.style,
  });

  @override
  State<FormFields> createState() => _FormFieldsState();
}

class _FormFieldsState extends State<FormFields> {
  @override
  Widget build(BuildContext context) {
    TextFormField field = TextFormField(
      inputFormatters: widget.inputFormatters,
      controller: widget.controller,
      enabled: widget.enabled,
      maxLength: widget.maxLength,
      keyboardType: widget.keyboardType,
      onTap: widget.onTap,
      maxLines: widget.maxLines ?? 1,
      readOnly: widget.readOnly ?? false,
      obscureText: widget.obsecureText ?? false,
      autofocus: widget.autofocus ?? false,
      onEditingComplete: () => FocusManager.instance.primaryFocus!.unfocus(),
      onTapOutside: (event) => FocusManager.instance.primaryFocus!.unfocus(),
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        label: widget.fLabel != null ? Text(widget.fLabel!) : null,
        hintText: widget.hintText,
        suffix: widget.suffix,
        suffixIcon: widget.suffixIcon,
        filled: true,
        fillColor: widget.fillColor ?? AppColors.white,
        prefixIcon: widget.prefixIcon,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: widget.fillColor != null
                ? AppColors.black26
                : AppColors.grey500,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: widget.fillColor != null
                ? AppColors.black12
                : AppColors.grey500,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: AppColors.primary,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        contentPadding: widget.contentPadding,
        isDense: widget.isDense,
      ),
      validator: widget.valid,
      style: widget.style,
    );
    if (widget.label != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    widget.label!,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.black,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  if (widget.isRequired == true) ...[
                    const SizedBox(width: 4),
                    Text(
                      '*',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: AppColors.danger,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ]
                ],
              ),
              if (widget.labelAction != null) ...[
                GestureDetector(
                  onTap: widget.labelAction,
                  child: Text(
                    'Edit',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
              ]
            ],
          ),
          const SizedBox(height: 8),
          field,
        ],
      );
    }

    return field;
  }
}

class FormDropdowns extends StatefulWidget {
  final String? label;
  final bool? isRequired;
  final dynamic initialItem;
  final List<Object>? items;
  final dynamic Function(Object?)? onChanged;
  final bool searchEnabled;
  final String? Function(dynamic)? validator;
  final BorderRadius? borderRadius;
  const FormDropdowns({
    super.key,
    this.label,
    this.isRequired,
    this.items,
    this.initialItem,
    this.onChanged,
    this.searchEnabled = true,
    this.validator,
    this.borderRadius,
  });

  @override
  State<FormDropdowns> createState() => _FormDropdownsState();
}

class _FormDropdownsState extends State<FormDropdowns> {
  @override
  Widget build(BuildContext context) {
    CustomDropdown field;

    if (widget.searchEnabled) {
      field = CustomDropdown.search(
        initialItem: widget.initialItem,
        onChanged: widget.onChanged,
        items: widget.items,
        closedHeaderPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 11,
        ),
        decoration: CustomDropdownDecoration(
          expandedBorder: Border.all(color: AppColors.grey500),
          expandedBorderRadius: widget.borderRadius ?? BorderRadius.circular(8),
          closedBorder: Border.all(color: AppColors.grey500),
          closedBorderRadius: widget.borderRadius ?? BorderRadius.circular(8),
        ),
        validator: widget.validator,
      );
    } else {
      field = CustomDropdown(
        initialItem: widget.initialItem != null && widget.initialItem.isNotEmpty
            ? widget.initialItem
            : null,
        onChanged: widget.onChanged,
        items: widget.items,
        closedHeaderPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 11,
        ),
        decoration: CustomDropdownDecoration(
          expandedBorder: Border.all(color: AppColors.grey500),
          expandedBorderRadius: BorderRadius.circular(8),
          closedBorder: Border.all(color: AppColors.grey500),
          closedBorderRadius: BorderRadius.circular(8),
        ),
        validator: widget.validator,
      );
    }

    if (widget.label != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    widget.label!,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.black,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  if (widget.isRequired == true) ...[
                    const SizedBox(width: 4),
                    Text(
                      '*',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: AppColors.danger,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ]
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          field,
        ],
      );
    }

    return field;
  }
}

class FormMultiDropdowns extends StatefulWidget {
  final String? label;
  final bool? isRequired;
  final List<Object>? items;
  final dynamic Function(List<dynamic>)? onListChanged;
  const FormMultiDropdowns({
    super.key,
    this.label,
    this.isRequired,
    this.items,
    this.onListChanged,
  });

  @override
  State<FormMultiDropdowns> createState() => _FormMultiDropdownsState();
}

class _FormMultiDropdownsState extends State<FormMultiDropdowns> {
  @override
  Widget build(BuildContext context) {
    CustomDropdown field;

    field = CustomDropdown.multiSelectSearch(
      items: widget.items,
      closedHeaderPadding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 11,
      ),
      decoration: CustomDropdownDecoration(
        expandedBorder: Border.all(color: AppColors.grey500),
        expandedBorderRadius: BorderRadius.circular(8),
        closedBorder: Border.all(color: AppColors.grey500),
        closedBorderRadius: BorderRadius.circular(8),
      ),
      onListChanged: widget.onListChanged,
    );

    if (widget.label != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    widget.label!,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.black,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  if (widget.isRequired == true) ...[
                    const SizedBox(width: 4),
                    Text(
                      '*',
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: AppColors.danger,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ]
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          field,
        ],
      );
    }

    return field;
  }
}
