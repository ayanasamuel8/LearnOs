import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/course.dart';
import 'course_list_notifier.dart';

class SearchState {
  const SearchState({
    required this.query,
    required this.activeFilter,
    required this.results,
  });

  final String query;
  final String activeFilter;
  final List<Course> results;

  SearchState copyWith({String? query, String? activeFilter, List<Course>? results}) =>
      SearchState(
        query: query ?? this.query,
        activeFilter: activeFilter ?? this.activeFilter,
        results: results ?? this.results,
      );
}

class SearchNotifier extends Notifier<SearchState> {
  @override
  SearchState build() => const SearchState(query: '', activeFilter: 'All', results: []);

  void search(String query) {
    final all = ref.read(courseListNotifierProvider).valueOrNull ?? [];
    state = state.copyWith(query: query, results: _filter(all, query, state.activeFilter));
  }

  void setFilter(String filter) {
    final all = ref.read(courseListNotifierProvider).valueOrNull ?? [];
    state = state.copyWith(activeFilter: filter, results: _filter(all, state.query, filter));
  }

  List<Course> _filter(List<Course> all, String query, String filter) {
    var results = all;
    if (query.isNotEmpty) {
      final q = query.toLowerCase();
      results = results
          .where((c) =>
              c.title.toLowerCase().contains(q) ||
              c.instructor.toLowerCase().contains(q))
          .toList();
    }
    if (filter != 'All') {
      results = results.where((c) {
        return switch (filter) {
          'Development' => c.title.toLowerCase().contains('flutter') ||
              c.title.toLowerCase().contains('web') ||
              c.title.toLowerCase().contains('react'),
          'Design' => c.title.toLowerCase().contains('design') ||
              c.title.toLowerCase().contains('ux'),
          'Business' => c.title.toLowerCase().contains('business'),
          'Data' => c.title.toLowerCase().contains('data') ||
              c.title.toLowerCase().contains('python'),
          _ => true,
        };
      }).toList();
    }
    return results;
  }
}

final searchNotifierProvider = NotifierProvider<SearchNotifier, SearchState>(SearchNotifier.new);
