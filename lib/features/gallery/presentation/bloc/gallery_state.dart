part of 'gallery_bloc.dart';

enum GalleryStatus { initial, loading, success, failure }

class GalleryState extends Equatable {
  final GalleryStatus status;
  final List<GalleryImage> images;
  final String? error;

  const GalleryState({
    this.status = GalleryStatus.initial,
    this.images = const [],
    this.error,
  });

  GalleryState copyWith({
    GalleryStatus? status,
    List<GalleryImage>? images,
    String? error,
  }) {
    return GalleryState(
      status: status ?? this.status,
      images: images ?? this.images,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, images, error];
}
