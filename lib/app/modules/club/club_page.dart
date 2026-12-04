import 'package:futzera_app/app/core/ui/app_colors.dart';
import 'package:futzera_app/app/core/ui/app_spacing.dart';
import 'package:futzera_app/app/core/ui/widget/club_status.dart';
import 'package:futzera_app/app/core/ui/widget/container_defaut.dart';
import 'package:futzera_app/app/core/ui/widget/field_label.dart';
import 'package:futzera_app/app/core/ui/widget/home_header.dart';
import 'package:futzera_app/app/core/ui/widget/primary_button.dart';
import 'package:futzera_app/app/modules/club/club_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ClubPage extends GetView<ClubController> {
  const ClubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            HomeHeader(
              topName: 'Club',
              playerName: 'User Name',
              level: 14,
              rating: 84,
              onProfileTap: () {
                // TODO: navegar para a página de perfil.
              },
            ),
            SizedBox(height: AppSpacing.md),
            ActiveClubCard(
              badgeUrl: 'badgeUrl',
              clubName: 'Vila Souza',
              divisionInfo: 'divisionInfo',
              overall: 100,
              wins: 100,
              draws: 0,
              losses: 0,
              winRate: 100,
            ),
            SizedBox(height: AppSpacing.md),
            PrimaryButton(
              widgetfinaly: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.social_distance_sharp,
                      color: AppColors.onPrimaryContainer,
                    ),
                    Column(
                      children: [
                        Text(
                          'DESAFIAR OUTRO TIME',
                          style: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                            letterSpacing: 0.8,
                            color: AppColors.onPrimaryContainer,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Proposta com local, data e racha de quadra',
                          style: TextStyle(color: AppColors.onPrimaryContainer),
                        ),
                      ],
                    ),
                            
                    Icon(
                      Icons.arrow_forward,
                      color: AppColors.onPrimaryContainer,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: AppSpacing.md),
            FieldLabel(
              title: 'DESAFIOS RECEBIDOS',
              colorTrailing: AppColors.goldContainer,
              trailing: '1 PENDENTE',
              icon: Icons.notifications_active,
              sizeIcon: 25,
              color: AppColors.gold,
            ),
            SizedBox(height: AppSpacing.xs),
            ContainerDefaut(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),

                            child: Icon(Icons.abc),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Trovão Azul F.C',
                                style: GoogleFonts.montserrat(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 20,
                                  letterSpacing: 0.8,
                                  color: AppColors.inverseSurface,
                                ),
                              ),

                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(right: 3),
                                    child: Icon(Icons.ac_unit_rounded),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 3),
                                    child: Text('Quinta-feira'),
                                  ),
                                  Padding(
                                    padding: const  EdgeInsets.only(right: 3),
                                    child: Text('21:00'),
                                  ),
                                  Text('Arena Morumbi'),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    'Taxa de quadra: 50% / 50% (RS 100 por time)',
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(children: [Text('OVR 79')]),
                        ],
                      ),

                      Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            PrimaryButton(
                              height: 45,
                              width: 120,
                              shadowColor: AppColors.surface,
                              gradientColor: [
                                AppColors.surfaceBright,
                                AppColors.surfaceBright,
                              ],
                              widgetfinaly: Center(
                                child: Text(
                                  'Recusar',
                                  style: GoogleFonts.montserrat(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                    letterSpacing: 0.8,
                                    color: AppColors.foregroundMuted,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: AppSpacing.xs),

                            PrimaryButton(
                              height: 45,
                              width: 120,
                              shadowColor: AppColors.surface,
                              gradientColor: [
                                AppColors.surfaceBright,
                                AppColors.surfaceBright,
                              ],
                              widgetfinaly: Center(
                                child: Text(
                                  'Horário',
                                  style: GoogleFonts.montserrat(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                    letterSpacing: 0.8,
                                    color: AppColors.cyan,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: AppSpacing.xs),
                            PrimaryButton(
                              height: 45,
                              width: 120,
                              widgetfinaly: Center(
                                child: Text(
                                  "Aceitar",
                                  style: GoogleFonts.montserrat(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 16,
                                    letterSpacing: 0.8,
                                    color: AppColors.onPrimaryContainer,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
