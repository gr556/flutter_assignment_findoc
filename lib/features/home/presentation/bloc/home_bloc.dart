import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../repository/home_repository.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository repository;

  HomeBloc(this.repository) : super(HomeInitial()) {
    on<FetchImages>((event, emit) async {
      emit(HomeLoading());
      try {
        final images = await repository.fetchImages();
        emit(HomeLoaded(images));
      } catch (e) {
        emit(HomeError("Failed to fetch images"));
      }
    });
  }
}

