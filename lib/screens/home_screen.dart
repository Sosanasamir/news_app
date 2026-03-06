import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:news_c17_online/core/theming/cubit/cubit.dart';
import 'package:news_c17_online/core/theming/base_colors.dart';
import 'package:news_c17_online/models/categories_model.dart';
import 'package:news_c17_online/screens/bloc/cubit.dart';
import 'package:news_c17_online/screens/views/categories_view.dart';
import 'package:news_c17_online/screens/views/drawer_view.dart';
import 'package:news_c17_online/screens/views/sources_view.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "/";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController searchController = TextEditingController();
  bool isSearching = false;
  CategoryModel? selectedCategory;

  void onClick(CategoryModel category) {
    setState(() {
      selectedCategory = category;
    });
  }

  void onDrawerClicked(String route) {
    Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemingCubit, BaseColors>(
      builder: (context, colors) {
        return LoaderOverlay(
          child: Scaffold(
            backgroundColor: colors.background,
            drawer: DrawerView(onClick: onDrawerClicked),
            appBar: AppBar(
              backgroundColor: colors.primary,
              centerTitle: true,
              title: isSearching
                  ? TextField(
                      style: TextStyle(color: colors.secondary),
                      cursorColor: colors.secondary,
                      controller: searchController,
                      autofocus: true,
                      decoration: const InputDecoration(
                        hintText: "Search news...",
                        border: InputBorder.none,
                      ),
                      onChanged: (value) {
                        context.read<HomeCubit>().searchNews(value);
                      },
                    )
                  : Text(
                      selectedCategory == null
                          ? "Home"
                          : selectedCategory!.label,
                      style: TextStyle(color: colors.secondary),
                    ),
              actions: [
                IconButton(
                  icon: Icon(
                    isSearching ? Icons.close : Icons.search,
                    color: colors.secondary,
                  ),
                  onPressed: () {
                    setState(() {
                      if (isSearching) {
                        searchController.clear();
                        context.read<HomeCubit>().searchNews("");
                      }
                      isSearching = !isSearching;
                    });
                  },
                ),
              ],
            ),
            body: selectedCategory == null
                ? CategoriesView(onClick: onClick)
                : SourcesView(categoryId: selectedCategory!.id),
          ),
        );
      },
    );
  }
}
