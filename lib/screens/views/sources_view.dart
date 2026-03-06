import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:news_c17_online/core/internet_checker.dart';
import 'package:news_c17_online/di.dart';
import 'package:news_c17_online/screens/bloc/cubit.dart';
import 'package:news_c17_online/screens/bloc/states.dart';
import 'package:news_c17_online/screens/news_screen.dart';
import 'package:news_c17_online/screens/repository/local/home_repo_local.dart';
import 'package:news_c17_online/screens/repository/remote/home_repo_remote.dart';

class SourcesView extends StatelessWidget {
  final String categoryId;

  const SourcesView({super.key, required this.categoryId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.read<HomeCubit>()..getSources(categoryId),
      child: BlocBuilder<HomeCubit, HomeStates>(
        builder: (context, state) {
          var bloc = context.read<HomeCubit>();
          return Column(
            children: [
              DefaultTabController(
                length: bloc.sources.length,
                initialIndex: bloc.selectedIndex,
                child: TabBar(
                  isScrollable: true,
                  onTap: (index) => bloc.changeSelectedSource(index),
                  tabs: bloc.sources
                      .map((e) => Tab(child: Text(e.name ?? "")))
                      .toList(),
                ),
              ),
              Expanded(
                child: NewsScreen(),
              ),
            ],
          );
        },
      ),
    );
  }
}
