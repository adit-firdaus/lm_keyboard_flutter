import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

class iOSTheme {
  // iOS 18 Colors
  static const Color iosBlue = Color(0xFF007AFF);
  static const Color iosGreen = Color(0xFF34C759);
  static const Color iosRed = Color(0xFFFF3B30);
  static const Color iosOrange = Color(0xFFFF9500);
  static const Color iosPurple = Color(0xFFAF52DE);
  static const Color iosPink = Color(0xFFFF2D55);
  static const Color iosTeal = Color(0xFF5AC8FA);
  static const Color iosYellow = Color(0xFFFFCC00);
  static const Color iosIndigo = Color(0xFF5856D6);

  // iOS Dark Mode Backgrounds
  static const Color systemBackground = Color(0xFF000000);
  static const Color secondarySystemBackground = Color(0xFF1C1C1E);
  static const Color tertiarySystemBackground = Color(0xFF2C2C2E);
  static const Color quaternarySystemBackground = Color(0xFF3A3A3C);
  static const Color groupedBackground = Color(0xFF000000);
  static const Color secondaryGroupedBackground = Color(0xFF1C1C1E);

  // iOS Labels
  static const Color label = Color(0xFFFFFFFF);
  static const Color secondaryLabel = Color(0xFF8E8E93);
  static const Color tertiaryLabel = Color(0xFF48484A);
  static const Color placeholderText = Color(0xFF8E8E93);

  // iOS Separators
  static const Color separator = Color(0xFF38383A);
  static const Color opaqueSeparator = Color(0xFF38383A);

  // iOS Fill
  static const Color systemFill = Color(0xFF787880);
  static const Color secondarySystemFill = Color(0xFF787880);
  static const Color tertiarySystemFill = Color(0xFF767680);
  static const Color quaternarySystemFill = Color(0xFF747480);

  // iOS Gray
  static const Color systemGray = Color(0xFF8E8E93);
  static const Color systemGray2 = Color(0xFF636366);
  static const Color systemGray3 = Color(0xFF48484A);
  static const Color systemGray4 = Color(0xFF3A3A3C);
  static const Color systemGray5 = Color(0xFF2C2C2E);
  static const Color systemGray6 = Color(0xFF1C1C1E);

  // iOS Effects
  static const Color iosBlurDark = Color(0xCC1C1C1E);
  static const Color iosBlurLight = Color(0xE6F2F2F7);

  // iOS Typography
  static const String fontFamily = '.SF Pro Text';
  static const String fontFamilyDisplay = '.SF Pro Display';

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: false,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: systemBackground,
      canvasColor: systemBackground,
      primaryColor: iosBlue,
      colorScheme: const ColorScheme.dark(
        primary: iosBlue,
        secondary: iosBlue,
        surface: secondarySystemBackground,
        background: systemBackground,
        error: iosRed,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: label,
        onBackground: label,
        onError: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: TextStyle(
          fontFamily: fontFamilyDisplay,
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: label,
          letterSpacing: -0.41,
        ),
        iconTheme: IconThemeData(color: iosBlue),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontFamily: fontFamilyDisplay,
          fontSize: 34,
          fontWeight: FontWeight.w700,
          color: label,
          letterSpacing: -0.41,
        ),
        displayMedium: TextStyle(
          fontFamily: fontFamilyDisplay,
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: label,
          letterSpacing: -0.36,
        ),
        displaySmall: TextStyle(
          fontFamily: fontFamilyDisplay,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: label,
          letterSpacing: -0.32,
        ),
        headlineLarge: TextStyle(
          fontFamily: fontFamilyDisplay,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: label,
          letterSpacing: -0.32,
        ),
        headlineMedium: TextStyle(
          fontFamily: fontFamily,
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: label,
          letterSpacing: -0.41,
        ),
        headlineSmall: TextStyle(
          fontFamily: fontFamily,
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: label,
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(
          fontFamily: fontFamilyDisplay,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: label,
          letterSpacing: -0.32,
        ),
        titleMedium: TextStyle(
          fontFamily: fontFamily,
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: label,
          letterSpacing: -0.41,
        ),
        titleSmall: TextStyle(
          fontFamily: fontFamily,
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: label,
          letterSpacing: -0.5,
        ),
        bodyLarge: TextStyle(
          fontFamily: fontFamily,
          fontSize: 17,
          fontWeight: FontWeight.w400,
          color: label,
          letterSpacing: -0.41,
        ),
        bodyMedium: TextStyle(
          fontFamily: fontFamily,
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: label,
          letterSpacing: -0.5,
        ),
        bodySmall: TextStyle(
          fontFamily: fontFamily,
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: secondaryLabel,
          letterSpacing: -0.08,
        ),
        labelLarge: TextStyle(
          fontFamily: fontFamily,
          fontSize: 17,
          fontWeight: FontWeight.w500,
          color: iosBlue,
          letterSpacing: -0.41,
        ),
        labelMedium: TextStyle(
          fontFamily: fontFamily,
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: secondaryLabel,
          letterSpacing: -0.5,
        ),
        labelSmall: TextStyle(
          fontFamily: fontFamily,
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: tertiaryLabel,
          letterSpacing: 0,
        ),
      ),
      buttonTheme: ButtonThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        buttonColor: iosBlue,
        textTheme: ButtonTextTheme.primary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: iosBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.41,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: iosBlue,
          side: const BorderSide(color: iosBlue, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.41,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: iosBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 17,
            fontWeight: FontWeight.w400,
            letterSpacing: -0.41,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: tertiarySystemBackground,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: iosBlue, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: iosRed, width: 1),
        ),
        hintStyle: const TextStyle(
          fontFamily: fontFamily,
          fontSize: 17,
          color: placeholderText,
          letterSpacing: -0.41,
        ),
        labelStyle: const TextStyle(
          fontFamily: fontFamily,
          fontSize: 15,
          color: secondaryLabel,
          letterSpacing: -0.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: secondarySystemBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: EdgeInsets.zero,
      ),
      dividerTheme: const DividerThemeData(
        color: separator,
        thickness: 0.5,
        space: 0.5,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return Colors.white;
          }
          return Colors.white.withOpacity(0.8);
        }),
        trackColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return iosGreen;
          }
          return systemGray3;
        }),
        trackOutlineColor: MaterialStateProperty.all(Colors.transparent),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return iosBlue;
          }
          return Colors.transparent;
        }),
        checkColor: MaterialStateProperty.all(Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        side: const BorderSide(color: systemGray3),
      ),
      radioTheme: RadioThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return iosBlue;
          }
          return systemGray3;
        }),
      ),
      sliderTheme: const SliderThemeData(
        activeTrackColor: iosBlue,
        inactiveTrackColor: systemGray3,
        thumbColor: Colors.white,
        overlayColor: Color(0x1F007AFF),
        trackHeight: 4,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: secondarySystemBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        elevation: 0,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: secondarySystemBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        elevation: 0,
        titleTextStyle: const TextStyle(
          fontFamily: fontFamilyDisplay,
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: label,
          letterSpacing: -0.41,
        ),
        contentTextStyle: const TextStyle(
          fontFamily: fontFamily,
          fontSize: 13,
          color: secondaryLabel,
          letterSpacing: -0.08,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: quaternarySystemBackground,
        contentTextStyle: const TextStyle(
          fontFamily: fontFamily,
          fontSize: 13,
          color: label,
          letterSpacing: -0.08,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        behavior: SnackBarBehavior.floating,
        elevation: 0,
      ),
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        minLeadingWidth: 0,
        dense: false,
      ),
      iconTheme: const IconThemeData(
        color: iosBlue,
        size: 24,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: iosBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: CircleBorder(),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: Colors.transparent,
    );
  }
}

// iOS-style widgets
class iOSCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  const iOSCard({
    super.key,
    required this.child,
    this.padding,
    this.backgroundColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? iOSTheme.secondarySystemBackground,
        borderRadius: borderRadius ?? BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.circular(12),
        child: child,
      ),
    );
  }
}

class iOSListSection extends StatelessWidget {
  final String? header;
  final String? footer;
  final List<Widget> children;
  final EdgeInsetsGeometry? padding;

  const iOSListSection({
    super.key,
    this.header,
    this.footer,
    required this.children,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (header != null)
          Padding(
            padding: const EdgeInsets.only(left: 16, bottom: 8),
            child: Text(
              header!,
              style: const TextStyle(
                fontFamily: iOSTheme.fontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: iOSTheme.secondaryLabel,
                letterSpacing: -0.08,
              ),
            ),
          ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: iOSTheme.secondarySystemBackground,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: _buildChildrenWithDividers(),
          ),
        ),
        if (footer != null)
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 8, right: 16),
            child: Text(
              footer!,
              style: const TextStyle(
                fontFamily: iOSTheme.fontFamily,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: iOSTheme.secondaryLabel,
                letterSpacing: -0.08,
              ),
            ),
          ),
      ],
    );
  }

  List<Widget> _buildChildrenWithDividers() {
    final result = <Widget>[];
    for (int i = 0; i < children.length; i++) {
      result.add(children[i]);
      if (i < children.length - 1) {
        result.add(
          const Padding(
            padding: EdgeInsets.only(left: 16),
            child: Divider(
              color: iOSTheme.separator,
              height: 0.5,
              thickness: 0.5,
            ),
          ),
        );
      }
    }
    return result;
  }
}

class iOSListTile extends StatelessWidget {
  final Widget? leading;
  final Widget title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? contentPadding;

  const iOSListTile({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.backgroundColor,
    this.contentPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor ?? Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.transparent,
        highlightColor: Colors.white.withOpacity(0.05),
        child: Container(
          padding: contentPadding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              if (leading != null) ...[
                leading!,
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    title,
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      DefaultTextStyle(
                        style: const TextStyle(
                          fontFamily: iOSTheme.fontFamily,
                          fontSize: 13,
                          color: iOSTheme.secondaryLabel,
                          letterSpacing: -0.08,
                        ),
                        child: subtitle!,
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 8),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class iOSButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final iOSButtonStyle style;
  final IconData? icon;
  final bool isFullWidth;

  const iOSButton({
    super.key,
    required this.text,
    this.onPressed,
    this.style = iOSButtonStyle.filled,
    this.icon,
    this.isFullWidth = true,
  });

  @override
  Widget build(BuildContext context) {
    Widget button;

    switch (style) {
      case iOSButtonStyle.filled:
        button = ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: iOSTheme.iosBlue,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          ),
          child: _buildButtonContent(Colors.white),
        );
        break;
      case iOSButtonStyle.tinted:
        button = ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: iOSTheme.iosBlue.withOpacity(0.15),
            foregroundColor: iOSTheme.iosBlue,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          ),
          child: _buildButtonContent(iOSTheme.iosBlue),
        );
        break;
      case iOSButtonStyle.plain:
        button = TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            foregroundColor: iOSTheme.iosBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          ),
          child: _buildButtonContent(iOSTheme.iosBlue),
        );
        break;
      case iOSButtonStyle.destructive:
        button = ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: iOSTheme.iosRed,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          ),
          child: _buildButtonContent(Colors.white),
        );
        break;
    }

    if (isFullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }

  Widget _buildButtonContent(Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 6),
        ],
        Text(
          text,
          style: TextStyle(
            fontFamily: iOSTheme.fontFamily,
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: color,
            letterSpacing: -0.41,
          ),
        ),
      ],
    );
  }
}

enum iOSButtonStyle {
  filled,
  tinted,
  plain,
  destructive,
}

class iOSToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;

  const iOSToggle({
    super.key,
    required this.value,
    this.onChanged,
    this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: value,
      onChanged: onChanged,
      activeColor: Colors.white,
      activeTrackColor: activeColor ?? iOSTheme.iosGreen,
      inactiveThumbColor: Colors.white,
      inactiveTrackColor: iOSTheme.systemGray3,
      trackOutlineColor: MaterialStateProperty.all(Colors.transparent),
    );
  }
}

class iOSStepIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final Color? activeColor;
  final Color? inactiveColor;

  const iOSStepIndicator({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.activeColor,
    this.inactiveColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalSteps, (index) {
        return Expanded(
          child: Container(
            height: 4,
            margin: EdgeInsets.only(right: index < totalSteps - 1 ? 6 : 0),
            decoration: BoxDecoration(
              color: index <= currentStep
                  ? (activeColor ?? iOSTheme.iosBlue)
                  : (inactiveColor ?? iOSTheme.systemGray3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }
}

class iOSBlurContainer extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;

  const iOSBlurContainer({
    super.key,
    required this.child,
    this.backgroundColor,
    this.borderRadius,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(12),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: backgroundColor ?? iOSTheme.iosBlurDark.withOpacity(0.8),
          borderRadius: borderRadius ?? BorderRadius.circular(12),
        ),
        child: child,
      ),
    );
  }
}
