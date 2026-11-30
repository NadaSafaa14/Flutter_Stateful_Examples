import 'package:flutter/material.dart';
import 'package:flutter_news_application/Models/News_Model.dart';
import 'package:flutter_news_application/Services/News_Service.dart';

// class NewsProvider extends ChangeNotifier {
//   NewsModel? newsModel;
//   NewsModel? searchModel;

//   String selectedCategory = "general";
//   String selectedLanguage = "en";

//   getNewsRequestData() async {
//     newsModel = await NewsService.getNewsRequest();
//     notifyListeners();
//   }

//   searchNewsRequestData(String query) async {
//     if (query.isEmpty) return;

//     newsModel = null;
//     notifyListeners();

//     try {
//       searchModel = await NewsService.searchNewsRequest(query);
//       notifyListeners();
//     } catch (e) {
//       throw Exception(e);
//     }
//   }

//   getNewsByCategoryRequestData({String? category}) async {
//     if (category != null) {
//       selectedCategory = category;
//       newsModel = null;
//       notifyListeners();
//     }
//     newsModel = await NewsService.getNewsByCategory(category: selectedCategory);
//     notifyListeners();
//   }

//   getNewsByCategoryAndLanguageRequestData({
//     String? category,
//     String? language,
//   }) async {
//     if (category != null) {
//       selectedCategory = category;
//     }

//     if (language != null) {
//       selectedLanguage = language;
//     }

//     newsModel = null;
//     notifyListeners();

//     try {
//       newsModel = await NewsService.getNewsByCategoryAndLanguage(
//         category: selectedCategory,
//         language: selectedLanguage,
//       );
//       notifyListeners();
//     } catch (e) {
//       newsModel = NewsModel(articles: []);
//       notifyListeners();
//     }
//   }
// }

class NewsProvider extends ChangeNotifier {
  NewsModel? newsModel;
  NewsModel? searchModel;

  String selectedCategory = "general";
  String selectedLanguage = "en";

  NewsProvider() {
    getNewsByCategoryAndLanguageRequestData(
      category: selectedCategory,
      language: selectedLanguage,
    );
  }

  searchNewsRequestData(String query) async {
    if (query.isEmpty) return;

    // newsModel = null;
    // notifyListeners();

    try {
      searchModel = await NewsService.searchNewsRequest(query);
      notifyListeners();
    } catch (e) {
      throw Exception(e);
    }
  }

  getNewsByCategoryAndLanguageRequestData({
    String? category,
    String? language,
  }) async {
    if (category != null) {
      selectedCategory = category;
    }
    if (language != null) {
      selectedLanguage = language;
    }

    newsModel = null;
    notifyListeners();

    try {
      newsModel = await NewsService.getNewsByCategoryAndLanguage(
        category: selectedCategory,
        language: selectedLanguage,
      );
      notifyListeners();
    } catch (e) {
      throw Exception(e);
    }
  }
}
