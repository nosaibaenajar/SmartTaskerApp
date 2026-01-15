import 'package:flutter/material.dart';

class AppTextFormField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final bool isPassword;
  final bool obscureText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final int? maxLines;
  final int? minLines;
  final bool? enabled;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final VoidCallback? onTap;
  final bool readOnly;
  final bool autofocus;
  final String? labelText;
  final String? errorText;
  final Color? fillColor;
  final Color? focusedBorderColor;
  final Color? enabledBorderColor;
  final Color? errorBorderColor;
  final double borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final bool showClearButton;
  final String? helperText;
  final bool isRequired;

  const AppTextFormField({
    super.key,
    required this.controller,
    required this.hint,
    this.isPassword = false,
    this.textInputAction = TextInputAction.next,
    this.obscureText = true,
    this.suffixIcon,
    this.prefixIcon,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.minLines,
    this.enabled = true,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.readOnly = false,
    this.autofocus = false,
    this.labelText,
    this.errorText,
    this.fillColor,
    this.focusedBorderColor,
    this.enabledBorderColor,
    this.errorBorderColor,
    this.borderRadius = 14.0,
    this.contentPadding,
    this.showClearButton = false,
    this.helperText,
    this.isRequired = false,
  });

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  bool _isFocused = false;
  bool _hasError = false;
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  void _clearText() {
    widget.controller.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final defaultFillColor = isDarkMode
        ? Colors.grey.shade900.withOpacity(0.6)
        : Colors.grey.shade50;

    final defaultFocusedBorderColor = theme.primaryColor;
    final defaultEnabledBorderColor = Colors.grey.shade300;
    final defaultErrorBorderColor = Colors.red.shade400;
    final defaultHintColor = Colors.grey.shade500;
    final defaultTextColor = isDarkMode ? Colors.white : Colors.grey.shade800;
    final defaultLabelColor = isDarkMode ? Colors.grey.shade300 : Colors.grey.shade700;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        //   علامة (*) إذا كان الحقل مطلوب
        if (widget.labelText != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0, right: 4.0),
            child: Row(
              children: [
                Text(
                  widget.labelText!,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: defaultLabelColor,
                  ),
                ),
                if (widget.isRequired)
                  Padding(
                    padding: const EdgeInsets.only(right: 4.0),
                    child: Text(
                      '*',
                      style: TextStyle(
                        color: Colors.red.shade400,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),

        Focus(
          onFocusChange: (hasFocus) {
            setState(() {
              _isFocused = hasFocus;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              boxShadow: _isFocused ? [
                BoxShadow(
                  color: (widget.focusedBorderColor ?? defaultFocusedBorderColor)
                      .withOpacity(0.2),
                  blurRadius: 12,
                  spreadRadius: 0,
                  offset: const Offset(0, 2),
                ),
              ] : [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.05),
                  blurRadius: 6,
                  spreadRadius: 0,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextFormField(
              controller: widget.controller,
              obscureText: widget.isPassword ? _obscureText : false,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: defaultTextColor,
                letterSpacing: widget.isPassword ? 1.5 : null,
              ),
              validator: (value) {
                final error = widget.validator?.call(value);
                setState(() {
                  _hasError = error != null;
                });
                return error;
              },
              keyboardType: widget.keyboardType,
              textInputAction: widget.textInputAction,
              onFieldSubmitted: widget.onFieldSubmitted,
              onChanged: (value) {
                widget.onChanged?.call(value);
                setState(() {
                  _hasError = false;
                });
              },
              onTap: widget.onTap,
              maxLines: widget.maxLines,
              minLines: widget.minLines,
              enabled: widget.enabled,
              readOnly: widget.readOnly,
              autofocus: widget.autofocus,
              cursorColor: widget.focusedBorderColor ?? defaultFocusedBorderColor,
              cursorWidth: 1.5,
              cursorRadius: const Radius.circular(1),
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: TextStyle(
                  fontSize: 15,
                  color: defaultHintColor,
                  fontWeight: FontWeight.w400,
                ),
                contentPadding: widget.contentPadding ?? EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: widget.maxLines == 1 ? 18 : 16,
                ),
                filled: true,
                fillColor: widget.fillColor ?? defaultFillColor,
                prefixIcon: widget.prefixIcon != null
                    ? Padding(
                  padding: const EdgeInsets.only(right: 12, left: 16),
                  child: widget.prefixIcon,
                )
                    : null,
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 24,
                  minHeight: 24,
                ),
                suffixIcon: _buildSuffixIcon(),
                suffixIconConstraints: const BoxConstraints(
                  minWidth: 48,
                  minHeight: 48,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(
                    color: _hasError
                        ? (widget.errorBorderColor ?? defaultErrorBorderColor)
                        : (widget.enabledBorderColor ?? defaultEnabledBorderColor),
                    width: 1.5,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(
                    color: _hasError
                        ? (widget.errorBorderColor ?? defaultErrorBorderColor)
                        : (widget.enabledBorderColor ?? defaultEnabledBorderColor),
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(
                    color: _hasError
                        ? (widget.errorBorderColor ?? defaultErrorBorderColor)
                        : (widget.focusedBorderColor ?? defaultFocusedBorderColor),
                    width: 2.0,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(
                    color: widget.errorBorderColor ?? defaultErrorBorderColor,
                    width: 1.5,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(
                    color: widget.errorBorderColor ?? defaultErrorBorderColor,
                    width: 2.0,
                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(
                    color: Colors.grey.shade300,
                    width: 1.5,
                  ),
                ),
                errorStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  height: 1.2,
                ),
                errorMaxLines: 2,
              ),
            ),
          ),
        ),

        if (widget.helperText != null && !_hasError)
          Padding(
            padding: const EdgeInsets.only(top: 6.0, right: 4.0),
            child: Text(
              widget.helperText!,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),


      ],
    );
  }

  Widget? _buildSuffixIcon() {
    if (_hasError) {
      return Padding(
        padding: const EdgeInsets.only(left: 16, right: 16),
        child: Icon(
          Icons.error_outline,
          color: Colors.red.shade400,
          size: 22,
        ),
      );
    }

    if (widget.isPassword) {
      return Padding(
        padding: const EdgeInsets.only(left: 16, right: 16),
        child: IconButton(
          onPressed: _togglePasswordVisibility,
          icon: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return ScaleTransition(
                scale: animation,
                child: child,
              );
            },
            child: Icon(
              _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              key: ValueKey<bool>(_obscureText),
              color: Colors.grey.shade600,
              size: 22,
            ),
          ),
          splashRadius: 20,
          tooltip: _obscureText ? 'إظهار كلمة المرور' : 'إخفاء كلمة المرور',
        ),
      );
    }

    if (widget.showClearButton &&
        widget.controller.text.isNotEmpty &&
        _isFocused) {
      return Padding(
        padding: const EdgeInsets.only(left: 16, right: 16),
        child: IconButton(
          onPressed: _clearText,
          icon: Icon(
            Icons.clear,
            color: Colors.grey.shade500,
            size: 20,
          ),
          splashRadius: 18,
          tooltip: 'مسح النص',
        ),
      );
    }

    if (widget.suffixIcon != null) {
      return Padding(
        padding: const EdgeInsets.only(left: 16, right: 16),
        child: widget.suffixIcon!,
      );
    }

    return null;
  }
}