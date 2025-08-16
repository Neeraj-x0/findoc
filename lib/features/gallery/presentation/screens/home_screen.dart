import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:findoc/features/gallery/presentation/bloc/gallery_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gallery')),
      body: BlocListener<GalleryBloc, GalleryState>(
        listenWhen: (p, c) => p.status != c.status && c.status == GalleryStatus.success,
        listener: (context, state) async {
          for (final img in state.images.take(3)) {
            precacheImage(CachedNetworkImageProvider(img.downloadUrl), context);
          }
        },
        child: BlocBuilder<GalleryBloc, GalleryState>(
          builder: (context, state) {
          switch (state.status) {
            case GalleryStatus.loading:
            case GalleryStatus.initial:
              return const Center(child: CircularProgressIndicator());
            case GalleryStatus.failure:
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(state.error ?? 'Failed to load images'),
                    const SizedBox(height: 8),
                    FilledButton(
                      onPressed: () => context.read<GalleryBloc>().add(const GalleryRefreshed()),
                      child: const Text('Retry'),
                    )
                  ],
                ),
              );
            case GalleryStatus.success:
              return RefreshIndicator(
                onRefresh: () async => context.read<GalleryBloc>().add(const GalleryRefreshed()),
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: state.images.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final img = state.images[index];
                    final width = MediaQuery.of(context).size.width;
                    final height = (width / img.aspectRatio).clamp(180, 500).toDouble();
                    return RepaintBoundary(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CachedNetworkImage(
                            imageUrl: img.downloadUrl,
                            width: double.infinity,
                            height: height,
                            fit: BoxFit.cover,
                            placeholder: (c, _) => Container(color: Colors.grey.shade300, height: height),
                            errorWidget: (c, _, __) => Container(
                              color: Colors.grey.shade200,
                              height: height,
                              child: const Icon(Icons.broken_image),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'By ${img.author}',
                              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'ID ${img.id} • ${img.width}x${img.height}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
          }
        }
        ),
      ),
    );
  }
}
