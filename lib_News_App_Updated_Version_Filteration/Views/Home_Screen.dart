import 'package:flutter/material.dart';
import 'package:flutter_news_application/Providers/News_Provider.dart';
import 'package:flutter_news_application/Views/News_Details_Screen.dart';
import 'package:flutter_news_application/Views/Search_Screen.dart';
import 'package:flutter_news_application/Widgets/CustomNewsCard.dart';
import 'package:provider/provider.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   final List<String> categories = const [
//     "general",
//     "business",
//     "entertainment",
//     "health",
//     "science",
//     "sports",
//     "technology",
//   ];

//   final List<String> languages = const [
//     "ar",
//     "de",
//     "en",
//     "es",
//     "fr",
//     "he",
//     "it",
//     "nl",
//     "no",
//     "pt",
//     "ru",
//     "sv",
//     "ud",
//     "zh",
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Top Headlines"),
//         centerTitle: true,
//         backgroundColor: Colors.purple,
//         foregroundColor: Colors.white,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.search),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => const SearchScreen()),
//               );
//             },
//           ),
//         ],
//       ),
//       body: Consumer<NewsProvider>(
//         builder: (context, value, child) {
//           if (value.newsModel == null) {
//             value.getNewsByCategoryAndLanguageRequestData(
//               category: "general",
//               language: "en",
//             );
//           }

//           return Column(
//             children: [
//               SizedBox(
//                 height: 60,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 10,
//                     vertical: 10,
//                   ),
//                   itemCount: categories.length,
//                   itemBuilder: (context, index) {
//                     final category = categories[index];
//                     final isSelected = value.selectedCategory == category;

//                     return Padding(
//                       padding: const EdgeInsets.only(right: 8.0),
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: isSelected
//                               ? Colors.purple
//                               : Colors.grey[600],
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                         ),
//                         onPressed: () {
//                           value.getNewsByCategoryAndLanguageRequestData(
//                             category: category,
//                           );
//                         },
//                         child: Text(category),
//                       ),
//                     );
//                   },
//                 ),
//               ),

//               SizedBox(
//                 height: 60,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 10,
//                     vertical: 10,
//                   ),
//                   itemCount: languages.length,
//                   itemBuilder: (context, index) {
//                     final language = languages[index];
//                     final isSelected = value.selectedLanguage == language;

//                     return Padding(
//                       padding: const EdgeInsets.only(right: 8.0),
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: isSelected
//                               ? Colors.purple
//                               : Colors.grey[600],
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                         ),
//                         onPressed: () {
//                           value.getNewsByCategoryAndLanguageRequestData(
//                             language: language,
//                           );
//                         },
//                         child: Text(language.toUpperCase()),
//                       ),
//                     );
//                   },
//                 ),
//               ),

//               Expanded(
//                 child: value.newsModel == null
//                     ? const Center(
//                         child: CircularProgressIndicator(color: Colors.purple),
//                       )
//                     : ListView.builder(
//                         itemCount: value.newsModel!.articles.length,
//                         itemBuilder: (context, index) {
//                           final news = value.newsModel!.articles[index];

//                           return GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) =>
//                                       NewsDetailsScreen(news: news),
//                                 ),
//                               );
//                             },
//                             child: CustomNewsCard(
//                               title: news["name"] ?? "No Title",
//                               description:
//                                   news["description"] ?? "No Description",
//                               // photoURL: news["url"],
//                             ),
//                           );
//                         },
//                       ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }






class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<String> categories = const [
    "general",
    "business",
    "entertainment",
    "health",
    "science",
    "sports",
    "technology",
  ];

  final List<String> languages = const [
    "ar",
    "de",
    "en",
    "es",
    "fr",
    "he",
    "it",
    "nl",
    "no",
    "pt",
    "ru",
    "sv",
    "ud",
    "zh",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Top Headlines"),
        centerTitle: true,
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },
          ),
        ],
      ),
      body: Consumer<NewsProvider>(
        builder: (context, value, child) {

          return Column(
            children: [
              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = value.selectedCategory == category;

                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isSelected
                              ? Colors.purple
                              : Colors.grey[600],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          value.getNewsByCategoryAndLanguageRequestData(
                            category: category,
                          );
                        },
                        child: Text(category),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  itemCount: languages.length,
                  itemBuilder: (context, index) {
                    final language = languages[index];
                    final isSelected = value.selectedLanguage == language;

                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isSelected
                              ? Colors.purple
                              : Colors.grey[600],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          value.getNewsByCategoryAndLanguageRequestData(
                            language: language,
                          );
                        },
                        child: Text(language.toUpperCase()),
                      ),
                    );
                  },
                ),
              ),

              Expanded(
                child: value.newsModel == null
                    ? const Center(
                        child: CircularProgressIndicator(color: Colors.purple),
                      )
                    : ListView.builder(
                        itemCount: value.newsModel!.articles.length,
                        itemBuilder: (context, index) {
                          final news = value.newsModel!.articles[index];

                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      NewsDetailsScreen(news: news),
                                ),
                              );
                            },
                            child: CustomNewsCard(
                              title: news["name"] ?? "No Title",
                              description:
                                  news["description"] ?? "No Description",
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}