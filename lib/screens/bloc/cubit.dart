import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c17_online/core/internet_checker.dart';
import 'package:news_c17_online/models/news_response.dart';
import 'package:news_c17_online/models/sources_reponse.dart';
import 'package:news_c17_online/screens/bloc/states.dart';
import 'package:news_c17_online/screens/repository/local/home_local_repo.dart';
import 'package:news_c17_online/screens/repository/remote/home_repo.dart';

//repository
// SOLID
// Differance between (Singleton & Factory & lazySingleton)
// DI
// interceptors

// Theming

@injectable
class HomeCubit extends Cubit<HomeStates> {
  HomeRemoteRepo repo;
  HomeLocalRepo localRepo;

  HomeCubit(this.repo, this.localRepo) : super(HomeInitState());

  List<Sources> sources = [];
  List<Articles> articles = [];
  List<Articles> allArticles = [];
  List<Articles> filteredArticles = [];
  int selectedIndex = 0;

  void changeSelectedSource(int index) {
    selectedIndex = index;
    emit(OnChangeSourceTab());
    getNewsData();
  }

  Future<void> getNewsData() async {
    emit(GetNewsDataLoadingState());

    try {
      NewsResponse newsResponse = InternetConnectivity().isConnected
          ? await repo.getNews(sources[selectedIndex].id ?? "")
          : await localRepo.getNews(sources[selectedIndex].id ?? "");

      if (newsResponse.status == "error") {
        emit(GetNewsDataErrorState(newsResponse.message ?? ""));
        return;
      }

      allArticles = newsResponse.articles ?? [];
      filteredArticles = allArticles;

      emit(GetNewsDataSuccessState());
    } catch (e) {
      emit(GetNewsDataErrorState(e.toString()));
    }
  }

  Future<void> getSources(String categoryId) async {
    emit(GetSourcesLoadingState());
    try {
      SourcesResponse sourcesResponse = InternetConnectivity().isConnected
          ? await repo.getSources(categoryId)
          : await localRepo.getSources(categoryId);

      sources = sourcesResponse.sources ?? [];

      emit(GetSourcesSuccessState());
      getNewsData();
    } catch (e) {
      emit(GetSourcesErrorState());
    }
  }

  // search funcion
  void searchNews(String query) {
    if (query.isEmpty) {
      filteredArticles = List.from(allArticles);
    } else {
      filteredArticles = allArticles.where((article) {
        final lowerQuery = query.toLowerCase();
        return (article.title ?? "").toLowerCase().contains(lowerQuery) ||
            (article.description ?? "").toLowerCase().contains(lowerQuery) ||
            (article.author ?? "").toLowerCase().contains(lowerQuery);
      }).toList();
    }

    emit(FilteredArticlesState()); 
  }
}
