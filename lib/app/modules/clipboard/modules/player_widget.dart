import 'package:material_ui/material_ui.dart';
import 'package:futzera_app/app/core/ui/app_colors.dart';


class PlayerWidget extends StatelessWidget {
  final String playerName;
  final String playerNumber;
  final String positionedPlayer;
  final double fiedWidth;
  final List<String> playerPositions;
  final Color? indicatorPositionedColor;

  const PlayerWidget({
    super.key,
    required this.playerName,
    required this.playerNumber,
    required this.positionedPlayer,
    required this.fiedWidth,
    required this.playerPositions,
    required this.indicatorPositionedColor,
  });

  @override
  Widget build(BuildContext context) {
    final double fontSizePosition = (fiedWidth * 0.020).clamp(8.0, 13.0);
    final double sizePosition = (fiedWidth * 0.028).clamp(8.0, 13.0);
    final double fontSizeName = (fiedWidth * 0.025).clamp(8.0, 13.0);
    final double fontSizeNumber = (fiedWidth * 0.028).clamp(8.0, 13.0);
    final String overAll = "84"; // Variavel teste para visualização
    // precisa implementar Overall no PlayerWidget.
    return Column(
       mainAxisSize: MainAxisSize.min,
      children: [
        SafeArea(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                   color: AppColors.goldContainer,
                  shape: BoxShape.circle,
                ),
                child: CircleAvatar(
                  radius: fiedWidth * 0.050,
                 // backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTwjK5A1FfvsuON0qiuZ9S0xaFb2LnwSEvd6nq-uKsx4exfgzCozwbC0uI&s=10',),
                  
                ),
              ),
              
              // posição do jogador.
              Positioned(
                right:sizePosition * 3 ,
                top:sizePosition * 2.5,
                child: Container(
                  width: fontSizeNumber * 1.8,
                  height: fontSizeNumber * 1.2,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      positionedPlayer,
                      style: TextStyle(color:indicatorPositionedColor, fontSize: fontSizePosition, fontWeight: FontWeight.bold ),
                    ),
                  ),
                ),
              ),
          
               //overAll do jogador 
               Positioned(
                left: sizePosition * 3,
                top: sizePosition * 2.3,
                child: Container(
                  width: fontSizeNumber * 1.8,
                  height: fontSizeNumber * 1.4,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      overAll,
                      style: TextStyle(color: AppColors.primary, fontSize: fontSizeNumber, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
          
          
              //numero do jogador
              Positioned(
                right: sizePosition * 2.8,
                bottom: sizePosition * 2.8,
                child: Container(
                  width: fontSizeNumber * 1.8,
                  height: fontSizeNumber * 1.4,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      playerNumber,
                      style: TextStyle(color: AppColors.gold, fontSize: fontSizeNumber, fontWeight: FontWeight(900)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // nome do jogador
          Text(
              playerName,
              style: TextStyle(color: Colors.white, fontSize:fontSizeName),
            ),
      ],
    );
  }
}