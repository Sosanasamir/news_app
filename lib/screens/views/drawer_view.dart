import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_c17_online/core/theming/cubit/cubit.dart';
import 'package:news_c17_online/core/theming/base_colors.dart';
import 'package:news_c17_online/core/theming/dark_colors.dart';

class DrawerView extends StatelessWidget {
  final void Function(String route) onClick;

  const DrawerView({super.key, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemingCubit, BaseColors>(
      builder: (context, colors) {
        return Container(
          color: colors.background,
          width: MediaQuery.of(context).size.width * 0.7,
          child: Column(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                color: colors.primary,
                child: Center(
                  child: Text(
                    "News App",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      color: colors.secondary,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12),
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(top: 18, left: 12),
                  width: double.infinity,
                  color: colors.secondary,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () {
                          onClick("/");
                        },
                        child: Text(
                          "Go To Home",
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            color: colors.primary,
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      Divider(color: Colors.grey, thickness: 1),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Dark Mode",
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              color: colors.primary,
                            ),
                          ),
                          Switch(
                            value: colors is DarkColors,
                            onChanged: (value) {
                              context.read<ThemingCubit>().changeTheming();
                            },
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Divider(color: Colors.grey, thickness: 1),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
