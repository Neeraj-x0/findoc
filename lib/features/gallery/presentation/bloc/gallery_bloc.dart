import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:findoc/features/gallery/data/gallery_repository.dart';

part 'gallery_event.dart';
part 'gallery_state.dart';

class GalleryBloc extends Bloc<GalleryEvent, GalleryState> {
  final GalleryRepository repository;
  GalleryBloc(this.repository) : super(const GalleryState()) {
    on<GalleryRequested>(_onRequested);
    on<GalleryRefreshed>(_onRequested);
  }

  Future<void> _onRequested(
    GalleryEvent event,
    Emitter<GalleryState> emit,
  ) async {
    emit(state.copyWith(status: GalleryStatus.loading, error: null));
    try {
      final items = await repository.fetchRandomImages(10);
      emit(state.copyWith(status: GalleryStatus.success, images: items));
    } catch (e) {
      emit(state.copyWith(status: GalleryStatus.failure, error: e.toString()));
    }
  }
}
