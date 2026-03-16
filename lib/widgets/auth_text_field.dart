import 'package:flutter/material.dart';

class AuthTextField extends StatefulWidget {
  const AuthTextField({
    super.key,
    this.label = '',
    required this.hintText,
    required this.icon,
    this.controller,
    this.labelStyle,
    this.textStyle,
    this.hintStyle,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.textCapitalization = TextCapitalization.none,
    this.obscureText = false,
    this.enabled = true,
    this.onSubmitted,
    this.height = 84,
    this.radius = 28,
    this.labelSpacing = 12,
    this.horizontalPadding = 20,
    this.iconBadgeSize = 44,
    this.iconSize = 22,
    this.focusTint = const Color(0xFF5A7D59),
    this.iconTint = const Color(0xFF92A2B8),
    this.surfaceTint = const Color(0xFFF8FBFF),
    this.restingTint = const Color(0xFFE9F0F8),
  });

  final String label;
  final String hintText;
  final IconData icon;
  final TextEditingController? controller;
  final TextStyle? labelStyle;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final TextCapitalization textCapitalization;
  final bool obscureText;
  final bool enabled;
  final ValueChanged<String>? onSubmitted;
  final double height;
  final double radius;
  final double labelSpacing;
  final double horizontalPadding;
  final double iconBadgeSize;
  final double iconSize;
  final Color focusTint;
  final Color iconTint;
  final Color surfaceTint;
  final Color restingTint;

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  late final FocusNode _focusNode;
  late bool _obscured;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _obscured = widget.obscureText;
    _focusNode = FocusNode()..addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    if (_focused == _focusNode.hasFocus) {
      return;
    }
    setState(() {
      _focused = _focusNode.hasFocus;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final labelStyle =
        widget.labelStyle ??
        TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: isDark ? const Color(0xFFF1F5FB) : const Color(0xFF1B2944),
        );
    final textStyle =
        widget.textStyle ??
        TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: isDark ? const Color(0xFFF1F5FB) : const Color(0xFF21324B),
        );
    final hintStyle =
        widget.hintStyle ??
        textStyle.copyWith(
          fontWeight: FontWeight.w500,
          color: isDark ? const Color(0xFF7F90A4) : const Color(0xFF98A8BE),
        );

    final rimColor = _focused
        ? widget.focusTint.withValues(alpha: 0.18)
        : isDark
        ? const Color(0xFF2D3B4A)
        : const Color(0xFFDDE6F0);
    final edgeColor = _focused
        ? widget.focusTint.withValues(alpha: 0.3)
        : isDark
        ? const Color(0xFF344556)
        : const Color(0xFFD5E0EC);
    final glowColor = _focused
        ? widget.focusTint.withValues(alpha: 0.14)
        : isDark
        ? const Color(0x44000000)
        : const Color(0x1227415A);
    final shellColor = _focused
        ? (isDark ? const Color(0xFF1A2634) : widget.surfaceTint)
        : (isDark ? const Color(0xFF162230) : widget.restingTint);
    final iconShellColor = _focused
        ? widget.focusTint.withValues(alpha: 0.1)
        : isDark
        ? const Color(0xFF1F2C39)
        : const Color(0xFFF2F6FB);
    final separatorColor = _focused
        ? widget.focusTint.withValues(alpha: 0.16)
        : isDark
        ? const Color(0xFF314252)
        : const Color(0xFFD9E3EE);
    final actionSurface = _focused
        ? widget.focusTint.withValues(alpha: 0.09)
        : isDark
        ? const Color(0xFF1F2B39)
        : const Color(0xFFF3F7FB);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label.isNotEmpty) Text(widget.label, style: labelStyle),
        if (widget.label.isNotEmpty) SizedBox(height: widget.labelSpacing),
        AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.all(_focused ? 1.4 : 1.1),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius + 4),
            color: rimColor,
            boxShadow: [
              BoxShadow(
                color: (isDark ? const Color(0xFF223041) : Colors.white)
                    .withValues(
                      alpha: isDark ? 0.32 : (_focused ? 0.82 : 0.68),
                    ),
                blurRadius: 22,
                offset: const Offset(-7, -6),
              ),
              BoxShadow(
                color: glowColor,
                blurRadius: _focused ? 34 : 24,
                offset: Offset(0, _focused ? 16 : 12),
              ),
            ],
          ),
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.radius),
              color: shellColor,
              border: Border.all(color: edgeColor, width: _focused ? 1.3 : 1),
            ),
            child: SizedBox(
              height: widget.height,
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: widget.horizontalPadding,
                      right: 14,
                    ),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      height: widget.iconBadgeSize,
                      width: widget.iconBadgeSize,
                      decoration: BoxDecoration(
                        color: iconShellColor,
                        borderRadius: BorderRadius.circular(
                          widget.iconBadgeSize * 0.34,
                        ),
                        border: Border.all(
                          color: _focused
                              ? widget.focusTint.withValues(alpha: 0.14)
                              : isDark
                              ? const Color(0xFF334454)
                              : const Color(0xFFDCE5F0),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:
                                (isDark
                                        ? const Color(0xFF223041)
                                        : Colors.white)
                                    .withValues(alpha: isDark ? 0.3 : 0.8),
                            blurRadius: 10,
                            offset: const Offset(-2, -2),
                          ),
                          BoxShadow(
                            color: isDark
                                ? const Color(0x26000000)
                                : const Color(0x0C27415A),
                            blurRadius: 14,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Icon(
                        widget.icon,
                        size: widget.iconSize,
                        color: _focused ? widget.focusTint : widget.iconTint,
                      ),
                    ),
                  ),
                  Container(
                    width: 1,
                    height: widget.height * 0.42,
                    decoration: BoxDecoration(
                      color: separatorColor,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Theme(
                          data: Theme.of(context).copyWith(
                            inputDecorationTheme: const InputDecorationTheme(
                              filled: false,
                              fillColor: Colors.transparent,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              focusedErrorBorder: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                          child: TextField(
                            controller: widget.controller,
                            focusNode: _focusNode,
                            keyboardType: widget.keyboardType,
                            textInputAction: widget.textInputAction,
                            autofillHints: widget.autofillHints,
                            textCapitalization: widget.textCapitalization,
                            obscureText: _obscured,
                            enabled: widget.enabled,
                            obscuringCharacter: '*',
                            cursorColor: widget.focusTint,
                            textAlignVertical: TextAlignVertical.center,
                            style: textStyle,
                            onSubmitted: widget.onSubmitted,
                            decoration: InputDecoration(
                              filled: false,
                              fillColor: Colors.transparent,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              focusedErrorBorder: InputBorder.none,
                              isCollapsed: true,
                              hintText: widget.hintText,
                              hintStyle: hintStyle,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (widget.obscureText)
                    Padding(
                      padding: EdgeInsets.only(
                        left: 12,
                        right: widget.horizontalPadding - 2,
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () {
                            setState(() {
                              _obscured = !_obscured;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOutCubic,
                            height: 38,
                            width: 38,
                            decoration: BoxDecoration(
                              color: actionSurface,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: _focused
                                    ? widget.focusTint.withValues(alpha: 0.14)
                                    : isDark
                                    ? const Color(0xFF334454)
                                    : const Color(0xFFE2EAF3),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      (isDark
                                              ? const Color(0xFF223041)
                                              : Colors.white)
                                          .withValues(
                                            alpha: isDark ? 0.26 : 0.56,
                                          ),
                                  blurRadius: 8,
                                  offset: const Offset(-1, -1),
                                ),
                              ],
                            ),
                            child: Icon(
                              _obscured
                                  ? Icons.visibility_rounded
                                  : Icons.visibility_off_rounded,
                              color: _focused
                                  ? widget.focusTint
                                  : widget.iconTint,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
