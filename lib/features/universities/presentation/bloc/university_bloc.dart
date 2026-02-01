import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_universities.dart';
import 'university_bloc_state.dart';

class UniversityBloc extends Bloc<UniversityEvent, UniversityState> {
  final GetUniversities getUniversities;
  static const int _pageSize = 20;

  UniversityBloc({required this.getUniversities})
    : super(const UniversityState()) {
    on<FetchUniversities>(_onFetchUniversities);
    on<ToggleLayout>(_onToggleLayout);
    on<LoadMoreUniversities>(_onLoadMoreUniversities);
    on<UpdateUniversity>(_onUpdateUniversity);
  }

  Future<void> _onFetchUniversities(
    FetchUniversities event,
    Emitter<UniversityState> emit,
  ) async {
    emit(state.copyWith(status: UniversityStatus.loading));
    try {
      final universities = await getUniversities();
      final initialDisplay = universities.take(_pageSize).toList();
      emit(
        state.copyWith(
          status: UniversityStatus.success,
          allUniversities: universities,
          displayedUniversities: initialDisplay,
          page: 1,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: UniversityStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _onToggleLayout(ToggleLayout event, Emitter<UniversityState> emit) {
    emit(state.copyWith(isGridView: !state.isGridView));
  }

  void _onLoadMoreUniversities(
    LoadMoreUniversities event,
    Emitter<UniversityState> emit,
  ) {
    if (state.displayedUniversities.length >= state.allUniversities.length)
      return;

    final nextPage = state.page + 1;
    final nextDisplay = state.allUniversities
        .take(nextPage * _pageSize)
        .toList();

    emit(state.copyWith(displayedUniversities: nextDisplay, page: nextPage));
  }

  void _onUpdateUniversity(
    UpdateUniversity event,
    Emitter<UniversityState> emit,
  ) {
    final allUpdated = state.allUniversities.map((u) {
      return u.name == event.updatedUniversity.name
          ? event.updatedUniversity
          : u;
    }).toList();

    final displayedUpdated = state.displayedUniversities.map((u) {
      return u.name == event.updatedUniversity.name
          ? event.updatedUniversity
          : u;
    }).toList();

    emit(
      state.copyWith(
        allUniversities: allUpdated,
        displayedUniversities: displayedUpdated,
      ),
    );
  }
}
