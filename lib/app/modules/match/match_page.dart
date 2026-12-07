import 'package:futzera_app/app/core/ui/app_colors.dart';
import 'package:futzera_app/app/core/ui/widget/home_header.dart';

import 'package:futzera_app/app/modules/match/match_controller.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';


class MatchPage extends GetView<MatchController> {
  
  const MatchPage({super.key});

    
    

    @override
    Widget build(BuildContext context) {
        return Scaffold(
      backgroundColor: AppColors.background,
      body:SafeArea(
          bottom: false,
          child: Column(
            children: [
              HomeHeader(
                topName: 'Partidas',
                playerName: 'User Name',
                level: 14,
                rating: 84,
                onProfileTap: () {
                  // TODO: navegar para a página de perfil.
                },
              ),
            ],
          ),
        ),
      );
    } 
}
