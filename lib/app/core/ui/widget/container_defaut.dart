import 'package:futzera_app/app/core/ui/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:futzera_app/app/core/ui/app_colors.dart';
import 'package:futzera_app/app/core/ui/app_spacing.dart';

class ContainerDefaut extends StatelessWidget {
  final Widget child;
  const ContainerDefaut({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
  final style = DefaultTextStyle.of(context).style;

 print('Cor padrão dos textos: ${style.color}');
print('Cor do TextTheme: ${Theme.of(context).textTheme.bodyMedium?.color}');
print('Cor do ColorScheme: ${Theme.of(context).colorScheme.onSurface}');;
    return Container(
      decoration: BoxDecoration(
        color: LoginColors.surfaceHigh.withValues(alpha: 0.64),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: Colors.white.withValues(alpha: 0.045)),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45,
            blurRadius: 28,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Stack(
        children: [
          child,
          Positioned(
            top: 0,
            left: 70,
            right: 70,
            child: Container(
              height: 1,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    Color(0x4D75FF9E),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Padding(padding: const EdgeInsets.all(AppSpacing.md)),
        ],
      ),
    );

  }
}
