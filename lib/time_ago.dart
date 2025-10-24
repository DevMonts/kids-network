String timeAgo(DateTime date) {
  final difference = DateTime.now().difference(date);
  if (difference.inSeconds == 0) {
    return 'agora';
  } else if (difference.inSeconds < 60) {
    return 'há ${difference.inSeconds} seg.';
  } else {
    return 'há ${difference.inMinutes} min.';
  }
}
