import 'package:material_ui/material_ui.dart';
import 'package:futzera_app/app/core/ui/app_colors.dart';
import 'package:futzera_app/app/core/ui/app_spacing.dart';

class PrimaryButton extends StatelessWidget {
  final Widget widgetfinaly;
  final VoidCallback? onPressed;
  final List<Color> gradientColor;
  final Color shadowColor;
  final double? width;
  final double? height;
  const PrimaryButton({
    super.key,
    this.height,
    this.width,
    this.onPressed,
    required this.widgetfinaly,
    this.gradientColor = const [AppColors.primary, AppColors.primaryStrong],
    this.shadowColor =  const Color.fromARGB(39, 0, 230, 119),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:  width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradientColor),
          borderRadius: BorderRadius.circular(AppRadius.sm),
          boxShadow: [
            BoxShadow(
              color: shadowColor,
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: widgetfinaly,
      ),
    );
  }
}

class PrimaryButtonTextStyle extends TextStyle {
  const PrimaryButtonTextStyle()
    : super(
        color: LoginColors.onPrimary,
        fontSize: 13,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.8,
      );
}
