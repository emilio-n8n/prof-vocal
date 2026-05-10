extension StringExtensions on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength - suffix.length)}$suffix';
  }
}

extension DateTimeExtensions on DateTime {
  String get formattedDate => '$day/$month/$year';

  String get formattedDateTime => '$day/$month/$year à ${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  String get relativeTime {
    final now = DateTime.now();
    final diff = now.difference(this);

    if (diff.inDays > 365) {
      return 'il y a ${(diff.inDays / 365).floor()} an(s)';
    } else if (diff.inDays > 30) {
      return 'il y a ${(diff.inDays / 30).floor()} mois';
    } else if (diff.inDays > 0) {
      return 'il y a ${diff.inDays} jour(s)';
    } else if (diff.inHours > 0) {
      return 'il y a ${diff.inHours}h';
    } else if (diff.inMinutes > 0) {
      return 'il y a ${diff.inMinutes}min';
    } else {
      return 'à l\'instant';
    }
  }

  String get duration {
    final diff = difference(DateTime(1970)); // Create a Duration from this DateTime
    final hours = diff.inHours;
    final minutes = diff.inMinutes.remainder(60);
    final seconds = diff.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}min';
    } else if (minutes > 0) {
      return '${minutes}min ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }
}

extension DurationExtensions on Duration {
  String get formatted {
    final hours = inHours;
    final minutes = inMinutes.remainder(60);
    final seconds = inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}min';
    } else if (minutes > 0) {
      return '${minutes}min ${seconds}s';
    } else {
      return '${seconds}s';
    }
  }
}

extension IntExtensions on int {
  String get ordinal {
    if (this >= 11 && this <= 13) return '${this}ème';
    switch (this % 10) {
      case 1:
        return '${this}er';
      case 2:
      case 3:
      case 4:
        return '${this}ème';
      default:
        return '${this}ème';
    }
  }
}