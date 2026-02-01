import 'package:equatable/equatable.dart';
import '../../domain/entities/university.dart';

abstract class UniversityEvent extends Equatable {
  const UniversityEvent();

  @override
  List<Object?> get props => [];
}

class FetchUniversities extends UniversityEvent {}

class ToggleLayout extends UniversityEvent {}

class LoadMoreUniversities extends UniversityEvent {}

class UpdateUniversity extends UniversityEvent {
  final University updatedUniversity;
  const UpdateUniversity(this.updatedUniversity);

  @override
  List<Object?> get props => [updatedUniversity];
}

enum UniversityStatus { initial, loading, success, error }

class UniversityState extends Equatable {
  final UniversityStatus status;
  final List<University> allUniversities;
  final List<University> displayedUniversities;
  final bool isGridView;
  final String? errorMessage;
  final int page;

  const UniversityState({
    this.status = UniversityStatus.initial,
    this.allUniversities = const [],
    this.displayedUniversities = const [],
    this.isGridView = false,
    this.errorMessage,
    this.page = 1,
  });

  UniversityState copyWith({
    UniversityStatus? status,
    List<University>? allUniversities,
    List<University>? displayedUniversities,
    bool? isGridView,
    String? errorMessage,
    int? page,
  }) {
    return UniversityState(
      status: status ?? this.status,
      allUniversities: allUniversities ?? this.allUniversities,
      displayedUniversities:
          displayedUniversities ?? this.displayedUniversities,
      isGridView: isGridView ?? this.isGridView,
      errorMessage: errorMessage ?? this.errorMessage,
      page: page ?? this.page,
    );
  }

  @override
  List<Object?> get props => [
    status,
    allUniversities,
    displayedUniversities,
    isGridView,
    errorMessage,
    page,
  ];
}
