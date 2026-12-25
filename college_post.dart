class CollegePost {
  final int id;
  final String title;
  final String link;
  final DateTime? date;
  final String excerpt;

  const CollegePost({
    required this.id,
    required this.title,
    required this.link,
    this.date,
    this.excerpt = '',
  });

  factory CollegePost.fromJson(Map<String, dynamic> json) {
    final rawTitle = json['title'] is Map ? json['title']['rendered'] : json['title'];
    final rawExcerpt = json['excerpt'] is Map ? json['excerpt']['rendered'] : '';
    return CollegePost(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: _stripHtml(rawTitle?.toString() ?? 'Untitled notice'),
      link: _officialDomainLink(json['link']?.toString()),
      date: DateTime.tryParse(json['date']?.toString() ?? ''),
      excerpt: _stripHtml(rawExcerpt?.toString() ?? ''),
    );
  }

  static String _officialDomainLink(String? raw) {
    if (raw == null || raw.isEmpty) return 'https://ssmkeshpur.ac.in';
    final uri = Uri.tryParse(raw);
    if (uri == null || !uri.hasScheme) return 'https://ssmkeshpur.ac.in';
    // Keep the original path/query while opening content under the app's
    // selected official domain. Confirm permalink parity before release.
    return uri.replace(scheme: 'https', host: 'ssmkeshpur.ac.in', port: null).toString();
  }

  static String _stripHtml(String input) => input
      .replaceAll(RegExp(r'<[^>]*>'), ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&#038;', '&')
      .replaceAll('&nbsp;', ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}
