import 'package:flutter/material.dart';
import 'package:zevro/core/theme/app_theme.dart';

/// Styled input field supporting both light User auth and dark Admin auth.
class ZevroTextField extends StatefulWidget {
  const ZevroTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.isPassword = false,
    this.isDark = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.textInputAction = TextInputAction.next,
  });

  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final bool isPassword;
  final bool isDark;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final TextInputAction textInputAction;

  @override
  State<ZevroTextField> createState() => _ZevroTextFieldState();
}

class _ZevroTextFieldState extends State<ZevroTextField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final textColor =
        widget.isDark ? ZevroColors.textOnDark : ZevroColors.textPrimary;
    final hintColor =
        widget.isDark ? ZevroColors.textMutedDark : ZevroColors.textSecondary;
    final fillColor =
        widget.isDark ? ZevroColors.darkCard : ZevroColors.cardLight;
    final borderColor =
        widget.isDark ? ZevroColors.darkBorder : ZevroColors.borderLight;

    return TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword && _obscure,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      style: TextStyle(color: textColor, fontSize: 14.5),
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyle(color: hintColor, fontSize: 14),
        filled: true,
        fillColor: fillColor,
        prefixIcon: Icon(widget.prefixIcon, color: hintColor, size: 20),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(
                  _obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: hintColor,
                  size: 20,
                ),
              )
            : null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: ZevroColors.primary, width: 1.6),
        ),
      ),
    );
  }
}
