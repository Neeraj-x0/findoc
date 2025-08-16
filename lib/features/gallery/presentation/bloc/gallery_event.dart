part of 'gallery_bloc.dart';

abstract class GalleryEvent extends Equatable {
  const GalleryEvent();
  @override
  List<Object?> get props => [];
}

class GalleryRequested extends GalleryEvent {
  const GalleryRequested();
}

class GalleryRefreshed extends GalleryEvent {
  const GalleryRefreshed();
}
