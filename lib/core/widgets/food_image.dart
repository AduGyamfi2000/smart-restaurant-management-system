import 'package:flutter/material.dart';

/// Displays a food image from a URL, gracefully falling back to a themed
/// placeholder while loading or on error (and in tests where the network is
/// unavailable).
class FoodImage extends StatelessWidget {
  const FoodImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  final String? url;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final placeholder = _placeholder(context);
    final source = url;
    if (source == null || source.isEmpty) return placeholder;

    return Image.network(
      source,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : placeholder,
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }

  Widget _placeholder(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: width,
      height: height,
      color: scheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: Icon(
        Icons.restaurant_menu,
        color: scheme.onSurfaceVariant,
        size: 32,
      ),
    );
  }
}
