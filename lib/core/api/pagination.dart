/// Backend pagination envelope.
///
/// The store_admin API returns:
/// `{current, pages, count, size, current_size, <itemsKey>: [...]}`
/// where the items key is `products`, `orders`, `payments`, etc. depending
/// on the resource. Repositories pass the items key when constructing via
/// the `fromJson` factory.
class Paginated<T> {
  const Paginated({
    required this.current,
    required this.pages,
    required this.count,
    required this.size,
    required this.currentSize,
    required this.items,
  });

  factory Paginated.fromJson(
    Map<String, dynamic> json,
    String itemsKey,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    final raw = (json[itemsKey] as List?) ?? const [];
    final items = raw
        .whereType<Map<String, dynamic>>()
        .map(fromJsonT)
        .toList(growable: false);
    return Paginated<T>(
      current: (json['current'] as num?)?.toInt() ?? 1,
      pages: (json['pages'] as num?)?.toInt() ?? 1,
      count: (json['count'] as num?)?.toInt() ?? items.length,
      size: (json['size'] as num?)?.toInt() ?? items.length,
      currentSize:
          (json['current_size'] as num?)?.toInt() ?? items.length,
      items: items,
    );
  }

  final int current;
  final int pages;
  final int count;
  final int size;
  final int currentSize;
  final List<T> items;

  bool get hasMore => current < pages;
  int get nextPage => hasMore ? current + 1 : current;

  Paginated<T> append(Paginated<T> next) => Paginated<T>(
        current: next.current,
        pages: next.pages,
        count: next.count,
        size: next.size,
        currentSize: next.currentSize,
        items: [...items, ...next.items],
      );

  static Paginated<T> empty<T>() => Paginated<T>(
        current: 1,
        pages: 1,
        count: 0,
        size: 0,
        currentSize: 0,
        items: const [],
      );
}
