// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SubjectsTable extends Subjects with TableInfo<$SubjectsTable, Subject> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SubjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _emojiMeta = const VerificationMeta('emoji');
  @override
  late final GeneratedColumn<String> emoji = GeneratedColumn<String>(
      'emoji', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('📚'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _sessionCountMeta =
      const VerificationMeta('sessionCount');
  @override
  late final GeneratedColumn<int> sessionCount = GeneratedColumn<int>(
      'session_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _streakDaysMeta =
      const VerificationMeta('streakDays');
  @override
  late final GeneratedColumn<int> streakDays = GeneratedColumn<int>(
      'streak_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastSessionAtMeta =
      const VerificationMeta('lastSessionAt');
  @override
  late final GeneratedColumn<DateTime> lastSessionAt =
      GeneratedColumn<DateTime>('last_session_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        description,
        emoji,
        createdAt,
        sessionCount,
        streakDays,
        lastSessionAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'subjects';
  @override
  VerificationContext validateIntegrity(Insertable<Subject> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('emoji')) {
      context.handle(
          _emojiMeta, emoji.isAcceptableOrUnknown(data['emoji']!, _emojiMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('session_count')) {
      context.handle(
          _sessionCountMeta,
          sessionCount.isAcceptableOrUnknown(
              data['session_count']!, _sessionCountMeta));
    }
    if (data.containsKey('streak_days')) {
      context.handle(
          _streakDaysMeta,
          streakDays.isAcceptableOrUnknown(
              data['streak_days']!, _streakDaysMeta));
    }
    if (data.containsKey('last_session_at')) {
      context.handle(
          _lastSessionAtMeta,
          lastSessionAt.isAcceptableOrUnknown(
              data['last_session_at']!, _lastSessionAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Subject map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Subject(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description']),
      emoji: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}emoji'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      sessionCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}session_count'])!,
      streakDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}streak_days'])!,
      lastSessionAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_session_at']),
    );
  }

  @override
  $SubjectsTable createAlias(String alias) {
    return $SubjectsTable(attachedDatabase, alias);
  }
}

class Subject extends DataClass implements Insertable<Subject> {
  final int id;
  final String title;
  final String? description;
  final String emoji;
  final DateTime createdAt;
  final int sessionCount;
  final int streakDays;
  final DateTime? lastSessionAt;
  const Subject(
      {required this.id,
      required this.title,
      this.description,
      required this.emoji,
      required this.createdAt,
      required this.sessionCount,
      required this.streakDays,
      this.lastSessionAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['emoji'] = Variable<String>(emoji);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['session_count'] = Variable<int>(sessionCount);
    map['streak_days'] = Variable<int>(streakDays);
    if (!nullToAbsent || lastSessionAt != null) {
      map['last_session_at'] = Variable<DateTime>(lastSessionAt);
    }
    return map;
  }

  SubjectsCompanion toCompanion(bool nullToAbsent) {
    return SubjectsCompanion(
      id: Value(id),
      title: Value(title),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      emoji: Value(emoji),
      createdAt: Value(createdAt),
      sessionCount: Value(sessionCount),
      streakDays: Value(streakDays),
      lastSessionAt: lastSessionAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSessionAt),
    );
  }

  factory Subject.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Subject(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String?>(json['description']),
      emoji: serializer.fromJson<String>(json['emoji']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      sessionCount: serializer.fromJson<int>(json['sessionCount']),
      streakDays: serializer.fromJson<int>(json['streakDays']),
      lastSessionAt: serializer.fromJson<DateTime?>(json['lastSessionAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String?>(description),
      'emoji': serializer.toJson<String>(emoji),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'sessionCount': serializer.toJson<int>(sessionCount),
      'streakDays': serializer.toJson<int>(streakDays),
      'lastSessionAt': serializer.toJson<DateTime?>(lastSessionAt),
    };
  }

  Subject copyWith(
          {int? id,
          String? title,
          Value<String?> description = const Value.absent(),
          String? emoji,
          DateTime? createdAt,
          int? sessionCount,
          int? streakDays,
          Value<DateTime?> lastSessionAt = const Value.absent()}) =>
      Subject(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description.present ? description.value : this.description,
        emoji: emoji ?? this.emoji,
        createdAt: createdAt ?? this.createdAt,
        sessionCount: sessionCount ?? this.sessionCount,
        streakDays: streakDays ?? this.streakDays,
        lastSessionAt:
            lastSessionAt.present ? lastSessionAt.value : this.lastSessionAt,
      );
  Subject copyWithCompanion(SubjectsCompanion data) {
    return Subject(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description:
          data.description.present ? data.description.value : this.description,
      emoji: data.emoji.present ? data.emoji.value : this.emoji,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      sessionCount: data.sessionCount.present
          ? data.sessionCount.value
          : this.sessionCount,
      streakDays:
          data.streakDays.present ? data.streakDays.value : this.streakDays,
      lastSessionAt: data.lastSessionAt.present
          ? data.lastSessionAt.value
          : this.lastSessionAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Subject(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('emoji: $emoji, ')
          ..write('createdAt: $createdAt, ')
          ..write('sessionCount: $sessionCount, ')
          ..write('streakDays: $streakDays, ')
          ..write('lastSessionAt: $lastSessionAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, description, emoji, createdAt,
      sessionCount, streakDays, lastSessionAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Subject &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.emoji == this.emoji &&
          other.createdAt == this.createdAt &&
          other.sessionCount == this.sessionCount &&
          other.streakDays == this.streakDays &&
          other.lastSessionAt == this.lastSessionAt);
}

class SubjectsCompanion extends UpdateCompanion<Subject> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> description;
  final Value<String> emoji;
  final Value<DateTime> createdAt;
  final Value<int> sessionCount;
  final Value<int> streakDays;
  final Value<DateTime?> lastSessionAt;
  const SubjectsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.emoji = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.sessionCount = const Value.absent(),
    this.streakDays = const Value.absent(),
    this.lastSessionAt = const Value.absent(),
  });
  SubjectsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    this.emoji = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.sessionCount = const Value.absent(),
    this.streakDays = const Value.absent(),
    this.lastSessionAt = const Value.absent(),
  }) : title = Value(title);
  static Insertable<Subject> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? emoji,
    Expression<DateTime>? createdAt,
    Expression<int>? sessionCount,
    Expression<int>? streakDays,
    Expression<DateTime>? lastSessionAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (emoji != null) 'emoji': emoji,
      if (createdAt != null) 'created_at': createdAt,
      if (sessionCount != null) 'session_count': sessionCount,
      if (streakDays != null) 'streak_days': streakDays,
      if (lastSessionAt != null) 'last_session_at': lastSessionAt,
    });
  }

  SubjectsCompanion copyWith(
      {Value<int>? id,
      Value<String>? title,
      Value<String?>? description,
      Value<String>? emoji,
      Value<DateTime>? createdAt,
      Value<int>? sessionCount,
      Value<int>? streakDays,
      Value<DateTime?>? lastSessionAt}) {
    return SubjectsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      emoji: emoji ?? this.emoji,
      createdAt: createdAt ?? this.createdAt,
      sessionCount: sessionCount ?? this.sessionCount,
      streakDays: streakDays ?? this.streakDays,
      lastSessionAt: lastSessionAt ?? this.lastSessionAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (emoji.present) {
      map['emoji'] = Variable<String>(emoji.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (sessionCount.present) {
      map['session_count'] = Variable<int>(sessionCount.value);
    }
    if (streakDays.present) {
      map['streak_days'] = Variable<int>(streakDays.value);
    }
    if (lastSessionAt.present) {
      map['last_session_at'] = Variable<DateTime>(lastSessionAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SubjectsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('emoji: $emoji, ')
          ..write('createdAt: $createdAt, ')
          ..write('sessionCount: $sessionCount, ')
          ..write('streakDays: $streakDays, ')
          ..write('lastSessionAt: $lastSessionAt')
          ..write(')'))
        .toString();
  }
}

class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _subjectIdMeta =
      const VerificationMeta('subjectId');
  @override
  late final GeneratedColumn<int> subjectId = GeneratedColumn<int>(
      'subject_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES subjects (id)'));
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
      'started_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _durationSecondsMeta =
      const VerificationMeta('durationSeconds');
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
      'duration_seconds', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _summaryMeta =
      const VerificationMeta('summary');
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
      'summary', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _transcriptMeta =
      const VerificationMeta('transcript');
  @override
  late final GeneratedColumn<String> transcript = GeneratedColumn<String>(
      'transcript', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _quizScoreMeta =
      const VerificationMeta('quizScore');
  @override
  late final GeneratedColumn<int> quizScore = GeneratedColumn<int>(
      'quiz_score', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        subjectId,
        startedAt,
        durationSeconds,
        summary,
        transcript,
        quizScore
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(Insertable<Session> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('subject_id')) {
      context.handle(_subjectIdMeta,
          subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta));
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
          _durationSecondsMeta,
          durationSeconds.isAcceptableOrUnknown(
              data['duration_seconds']!, _durationSecondsMeta));
    }
    if (data.containsKey('summary')) {
      context.handle(_summaryMeta,
          summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta));
    }
    if (data.containsKey('transcript')) {
      context.handle(
          _transcriptMeta,
          transcript.isAcceptableOrUnknown(
              data['transcript']!, _transcriptMeta));
    }
    if (data.containsKey('quiz_score')) {
      context.handle(_quizScoreMeta,
          quizScore.isAcceptableOrUnknown(data['quiz_score']!, _quizScoreMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      subjectId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}subject_id'])!,
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}started_at'])!,
      durationSeconds: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_seconds'])!,
      summary: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}summary']),
      transcript: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}transcript']),
      quizScore: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quiz_score']),
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final int id;
  final int subjectId;
  final DateTime startedAt;
  final int durationSeconds;
  final String? summary;
  final String? transcript;
  final int? quizScore;
  const Session(
      {required this.id,
      required this.subjectId,
      required this.startedAt,
      required this.durationSeconds,
      this.summary,
      this.transcript,
      this.quizScore});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['subject_id'] = Variable<int>(subjectId);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['duration_seconds'] = Variable<int>(durationSeconds);
    if (!nullToAbsent || summary != null) {
      map['summary'] = Variable<String>(summary);
    }
    if (!nullToAbsent || transcript != null) {
      map['transcript'] = Variable<String>(transcript);
    }
    if (!nullToAbsent || quizScore != null) {
      map['quiz_score'] = Variable<int>(quizScore);
    }
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      subjectId: Value(subjectId),
      startedAt: Value(startedAt),
      durationSeconds: Value(durationSeconds),
      summary: summary == null && nullToAbsent
          ? const Value.absent()
          : Value(summary),
      transcript: transcript == null && nullToAbsent
          ? const Value.absent()
          : Value(transcript),
      quizScore: quizScore == null && nullToAbsent
          ? const Value.absent()
          : Value(quizScore),
    );
  }

  factory Session.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      id: serializer.fromJson<int>(json['id']),
      subjectId: serializer.fromJson<int>(json['subjectId']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      durationSeconds: serializer.fromJson<int>(json['durationSeconds']),
      summary: serializer.fromJson<String?>(json['summary']),
      transcript: serializer.fromJson<String?>(json['transcript']),
      quizScore: serializer.fromJson<int?>(json['quizScore']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'subjectId': serializer.toJson<int>(subjectId),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'durationSeconds': serializer.toJson<int>(durationSeconds),
      'summary': serializer.toJson<String?>(summary),
      'transcript': serializer.toJson<String?>(transcript),
      'quizScore': serializer.toJson<int?>(quizScore),
    };
  }

  Session copyWith(
          {int? id,
          int? subjectId,
          DateTime? startedAt,
          int? durationSeconds,
          Value<String?> summary = const Value.absent(),
          Value<String?> transcript = const Value.absent(),
          Value<int?> quizScore = const Value.absent()}) =>
      Session(
        id: id ?? this.id,
        subjectId: subjectId ?? this.subjectId,
        startedAt: startedAt ?? this.startedAt,
        durationSeconds: durationSeconds ?? this.durationSeconds,
        summary: summary.present ? summary.value : this.summary,
        transcript: transcript.present ? transcript.value : this.transcript,
        quizScore: quizScore.present ? quizScore.value : this.quizScore,
      );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      id: data.id.present ? data.id.value : this.id,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      summary: data.summary.present ? data.summary.value : this.summary,
      transcript:
          data.transcript.present ? data.transcript.value : this.transcript,
      quizScore: data.quizScore.present ? data.quizScore.value : this.quizScore,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('id: $id, ')
          ..write('subjectId: $subjectId, ')
          ..write('startedAt: $startedAt, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('summary: $summary, ')
          ..write('transcript: $transcript, ')
          ..write('quizScore: $quizScore')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, subjectId, startedAt, durationSeconds,
      summary, transcript, quizScore);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.id == this.id &&
          other.subjectId == this.subjectId &&
          other.startedAt == this.startedAt &&
          other.durationSeconds == this.durationSeconds &&
          other.summary == this.summary &&
          other.transcript == this.transcript &&
          other.quizScore == this.quizScore);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<int> id;
  final Value<int> subjectId;
  final Value<DateTime> startedAt;
  final Value<int> durationSeconds;
  final Value<String?> summary;
  final Value<String?> transcript;
  final Value<int?> quizScore;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.summary = const Value.absent(),
    this.transcript = const Value.absent(),
    this.quizScore = const Value.absent(),
  });
  SessionsCompanion.insert({
    this.id = const Value.absent(),
    required int subjectId,
    required DateTime startedAt,
    this.durationSeconds = const Value.absent(),
    this.summary = const Value.absent(),
    this.transcript = const Value.absent(),
    this.quizScore = const Value.absent(),
  })  : subjectId = Value(subjectId),
        startedAt = Value(startedAt);
  static Insertable<Session> custom({
    Expression<int>? id,
    Expression<int>? subjectId,
    Expression<DateTime>? startedAt,
    Expression<int>? durationSeconds,
    Expression<String>? summary,
    Expression<String>? transcript,
    Expression<int>? quizScore,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (subjectId != null) 'subject_id': subjectId,
      if (startedAt != null) 'started_at': startedAt,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (summary != null) 'summary': summary,
      if (transcript != null) 'transcript': transcript,
      if (quizScore != null) 'quiz_score': quizScore,
    });
  }

  SessionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? subjectId,
      Value<DateTime>? startedAt,
      Value<int>? durationSeconds,
      Value<String?>? summary,
      Value<String?>? transcript,
      Value<int?>? quizScore}) {
    return SessionsCompanion(
      id: id ?? this.id,
      subjectId: subjectId ?? this.subjectId,
      startedAt: startedAt ?? this.startedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      summary: summary ?? this.summary,
      transcript: transcript ?? this.transcript,
      quizScore: quizScore ?? this.quizScore,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<int>(subjectId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (transcript.present) {
      map['transcript'] = Variable<String>(transcript.value);
    }
    if (quizScore.present) {
      map['quiz_score'] = Variable<int>(quizScore.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('id: $id, ')
          ..write('subjectId: $subjectId, ')
          ..write('startedAt: $startedAt, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('summary: $summary, ')
          ..write('transcript: $transcript, ')
          ..write('quizScore: $quizScore')
          ..write(')'))
        .toString();
  }
}

class $ConceptsTable extends Concepts with TableInfo<$ConceptsTable, Concept> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConceptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _subjectIdMeta =
      const VerificationMeta('subjectId');
  @override
  late final GeneratedColumn<int> subjectId = GeneratedColumn<int>(
      'subject_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES subjects (id)'));
  static const VerificationMeta _termMeta = const VerificationMeta('term');
  @override
  late final GeneratedColumn<String> term = GeneratedColumn<String>(
      'term', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _explanationMeta =
      const VerificationMeta('explanation');
  @override
  late final GeneratedColumn<String> explanation = GeneratedColumn<String>(
      'explanation', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _masteryLevelMeta =
      const VerificationMeta('masteryLevel');
  @override
  late final GeneratedColumn<int> masteryLevel = GeneratedColumn<int>(
      'mastery_level', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastSeenMeta =
      const VerificationMeta('lastSeen');
  @override
  late final GeneratedColumn<DateTime> lastSeen = GeneratedColumn<DateTime>(
      'last_seen', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, subjectId, term, explanation, masteryLevel, lastSeen];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'concepts';
  @override
  VerificationContext validateIntegrity(Insertable<Concept> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('subject_id')) {
      context.handle(_subjectIdMeta,
          subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta));
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('term')) {
      context.handle(
          _termMeta, term.isAcceptableOrUnknown(data['term']!, _termMeta));
    } else if (isInserting) {
      context.missing(_termMeta);
    }
    if (data.containsKey('explanation')) {
      context.handle(
          _explanationMeta,
          explanation.isAcceptableOrUnknown(
              data['explanation']!, _explanationMeta));
    } else if (isInserting) {
      context.missing(_explanationMeta);
    }
    if (data.containsKey('mastery_level')) {
      context.handle(
          _masteryLevelMeta,
          masteryLevel.isAcceptableOrUnknown(
              data['mastery_level']!, _masteryLevelMeta));
    }
    if (data.containsKey('last_seen')) {
      context.handle(_lastSeenMeta,
          lastSeen.isAcceptableOrUnknown(data['last_seen']!, _lastSeenMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Concept map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Concept(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      subjectId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}subject_id'])!,
      term: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}term'])!,
      explanation: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}explanation'])!,
      masteryLevel: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}mastery_level'])!,
      lastSeen: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}last_seen'])!,
    );
  }

  @override
  $ConceptsTable createAlias(String alias) {
    return $ConceptsTable(attachedDatabase, alias);
  }
}

class Concept extends DataClass implements Insertable<Concept> {
  final int id;
  final int subjectId;
  final String term;
  final String explanation;
  final int masteryLevel;
  final DateTime lastSeen;
  const Concept(
      {required this.id,
      required this.subjectId,
      required this.term,
      required this.explanation,
      required this.masteryLevel,
      required this.lastSeen});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['subject_id'] = Variable<int>(subjectId);
    map['term'] = Variable<String>(term);
    map['explanation'] = Variable<String>(explanation);
    map['mastery_level'] = Variable<int>(masteryLevel);
    map['last_seen'] = Variable<DateTime>(lastSeen);
    return map;
  }

  ConceptsCompanion toCompanion(bool nullToAbsent) {
    return ConceptsCompanion(
      id: Value(id),
      subjectId: Value(subjectId),
      term: Value(term),
      explanation: Value(explanation),
      masteryLevel: Value(masteryLevel),
      lastSeen: Value(lastSeen),
    );
  }

  factory Concept.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Concept(
      id: serializer.fromJson<int>(json['id']),
      subjectId: serializer.fromJson<int>(json['subjectId']),
      term: serializer.fromJson<String>(json['term']),
      explanation: serializer.fromJson<String>(json['explanation']),
      masteryLevel: serializer.fromJson<int>(json['masteryLevel']),
      lastSeen: serializer.fromJson<DateTime>(json['lastSeen']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'subjectId': serializer.toJson<int>(subjectId),
      'term': serializer.toJson<String>(term),
      'explanation': serializer.toJson<String>(explanation),
      'masteryLevel': serializer.toJson<int>(masteryLevel),
      'lastSeen': serializer.toJson<DateTime>(lastSeen),
    };
  }

  Concept copyWith(
          {int? id,
          int? subjectId,
          String? term,
          String? explanation,
          int? masteryLevel,
          DateTime? lastSeen}) =>
      Concept(
        id: id ?? this.id,
        subjectId: subjectId ?? this.subjectId,
        term: term ?? this.term,
        explanation: explanation ?? this.explanation,
        masteryLevel: masteryLevel ?? this.masteryLevel,
        lastSeen: lastSeen ?? this.lastSeen,
      );
  Concept copyWithCompanion(ConceptsCompanion data) {
    return Concept(
      id: data.id.present ? data.id.value : this.id,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      term: data.term.present ? data.term.value : this.term,
      explanation:
          data.explanation.present ? data.explanation.value : this.explanation,
      masteryLevel: data.masteryLevel.present
          ? data.masteryLevel.value
          : this.masteryLevel,
      lastSeen: data.lastSeen.present ? data.lastSeen.value : this.lastSeen,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Concept(')
          ..write('id: $id, ')
          ..write('subjectId: $subjectId, ')
          ..write('term: $term, ')
          ..write('explanation: $explanation, ')
          ..write('masteryLevel: $masteryLevel, ')
          ..write('lastSeen: $lastSeen')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, subjectId, term, explanation, masteryLevel, lastSeen);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Concept &&
          other.id == this.id &&
          other.subjectId == this.subjectId &&
          other.term == this.term &&
          other.explanation == this.explanation &&
          other.masteryLevel == this.masteryLevel &&
          other.lastSeen == this.lastSeen);
}

class ConceptsCompanion extends UpdateCompanion<Concept> {
  final Value<int> id;
  final Value<int> subjectId;
  final Value<String> term;
  final Value<String> explanation;
  final Value<int> masteryLevel;
  final Value<DateTime> lastSeen;
  const ConceptsCompanion({
    this.id = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.term = const Value.absent(),
    this.explanation = const Value.absent(),
    this.masteryLevel = const Value.absent(),
    this.lastSeen = const Value.absent(),
  });
  ConceptsCompanion.insert({
    this.id = const Value.absent(),
    required int subjectId,
    required String term,
    required String explanation,
    this.masteryLevel = const Value.absent(),
    this.lastSeen = const Value.absent(),
  })  : subjectId = Value(subjectId),
        term = Value(term),
        explanation = Value(explanation);
  static Insertable<Concept> custom({
    Expression<int>? id,
    Expression<int>? subjectId,
    Expression<String>? term,
    Expression<String>? explanation,
    Expression<int>? masteryLevel,
    Expression<DateTime>? lastSeen,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (subjectId != null) 'subject_id': subjectId,
      if (term != null) 'term': term,
      if (explanation != null) 'explanation': explanation,
      if (masteryLevel != null) 'mastery_level': masteryLevel,
      if (lastSeen != null) 'last_seen': lastSeen,
    });
  }

  ConceptsCompanion copyWith(
      {Value<int>? id,
      Value<int>? subjectId,
      Value<String>? term,
      Value<String>? explanation,
      Value<int>? masteryLevel,
      Value<DateTime>? lastSeen}) {
    return ConceptsCompanion(
      id: id ?? this.id,
      subjectId: subjectId ?? this.subjectId,
      term: term ?? this.term,
      explanation: explanation ?? this.explanation,
      masteryLevel: masteryLevel ?? this.masteryLevel,
      lastSeen: lastSeen ?? this.lastSeen,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<int>(subjectId.value);
    }
    if (term.present) {
      map['term'] = Variable<String>(term.value);
    }
    if (explanation.present) {
      map['explanation'] = Variable<String>(explanation.value);
    }
    if (masteryLevel.present) {
      map['mastery_level'] = Variable<int>(masteryLevel.value);
    }
    if (lastSeen.present) {
      map['last_seen'] = Variable<DateTime>(lastSeen.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConceptsCompanion(')
          ..write('id: $id, ')
          ..write('subjectId: $subjectId, ')
          ..write('term: $term, ')
          ..write('explanation: $explanation, ')
          ..write('masteryLevel: $masteryLevel, ')
          ..write('lastSeen: $lastSeen')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SubjectsTable subjects = $SubjectsTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $ConceptsTable concepts = $ConceptsTable(this);
  late final SubjectsDao subjectsDao = SubjectsDao(this as AppDatabase);
  late final SessionsDao sessionsDao = SessionsDao(this as AppDatabase);
  late final ConceptsDao conceptsDao = ConceptsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [subjects, sessions, concepts];
}

typedef $$SubjectsTableCreateCompanionBuilder = SubjectsCompanion Function({
  Value<int> id,
  required String title,
  Value<String?> description,
  Value<String> emoji,
  Value<DateTime> createdAt,
  Value<int> sessionCount,
  Value<int> streakDays,
  Value<DateTime?> lastSessionAt,
});
typedef $$SubjectsTableUpdateCompanionBuilder = SubjectsCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String?> description,
  Value<String> emoji,
  Value<DateTime> createdAt,
  Value<int> sessionCount,
  Value<int> streakDays,
  Value<DateTime?> lastSessionAt,
});

class $$SubjectsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SubjectsTable,
    Subject,
    $$SubjectsTableFilterComposer,
    $$SubjectsTableOrderingComposer,
    $$SubjectsTableCreateCompanionBuilder,
    $$SubjectsTableUpdateCompanionBuilder> {
  $$SubjectsTableTableManager(_$AppDatabase db, $SubjectsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$SubjectsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$SubjectsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> description = const Value.absent(),
            Value<String> emoji = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> sessionCount = const Value.absent(),
            Value<int> streakDays = const Value.absent(),
            Value<DateTime?> lastSessionAt = const Value.absent(),
          }) =>
              SubjectsCompanion(
            id: id,
            title: title,
            description: description,
            emoji: emoji,
            createdAt: createdAt,
            sessionCount: sessionCount,
            streakDays: streakDays,
            lastSessionAt: lastSessionAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String title,
            Value<String?> description = const Value.absent(),
            Value<String> emoji = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> sessionCount = const Value.absent(),
            Value<int> streakDays = const Value.absent(),
            Value<DateTime?> lastSessionAt = const Value.absent(),
          }) =>
              SubjectsCompanion.insert(
            id: id,
            title: title,
            description: description,
            emoji: emoji,
            createdAt: createdAt,
            sessionCount: sessionCount,
            streakDays: streakDays,
            lastSessionAt: lastSessionAt,
          ),
        ));
}

class $$SubjectsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $SubjectsTable> {
  $$SubjectsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get description => $state.composableBuilder(
      column: $state.table.description,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get emoji => $state.composableBuilder(
      column: $state.table.emoji,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get sessionCount => $state.composableBuilder(
      column: $state.table.sessionCount,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get streakDays => $state.composableBuilder(
      column: $state.table.streakDays,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get lastSessionAt => $state.composableBuilder(
      column: $state.table.lastSessionAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ComposableFilter sessionsRefs(
      ComposableFilter Function($$SessionsTableFilterComposer f) f) {
    final $$SessionsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $state.db.sessions,
        getReferencedColumn: (t) => t.subjectId,
        builder: (joinBuilder, parentComposers) =>
            $$SessionsTableFilterComposer(ComposerState(
                $state.db, $state.db.sessions, joinBuilder, parentComposers)));
    return f(composer);
  }

  ComposableFilter conceptsRefs(
      ComposableFilter Function($$ConceptsTableFilterComposer f) f) {
    final $$ConceptsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $state.db.concepts,
        getReferencedColumn: (t) => t.subjectId,
        builder: (joinBuilder, parentComposers) =>
            $$ConceptsTableFilterComposer(ComposerState(
                $state.db, $state.db.concepts, joinBuilder, parentComposers)));
    return f(composer);
  }
}

class $$SubjectsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $SubjectsTable> {
  $$SubjectsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get title => $state.composableBuilder(
      column: $state.table.title,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get description => $state.composableBuilder(
      column: $state.table.description,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get emoji => $state.composableBuilder(
      column: $state.table.emoji,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get createdAt => $state.composableBuilder(
      column: $state.table.createdAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get sessionCount => $state.composableBuilder(
      column: $state.table.sessionCount,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get streakDays => $state.composableBuilder(
      column: $state.table.streakDays,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get lastSessionAt => $state.composableBuilder(
      column: $state.table.lastSessionAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));
}

typedef $$SessionsTableCreateCompanionBuilder = SessionsCompanion Function({
  Value<int> id,
  required int subjectId,
  required DateTime startedAt,
  Value<int> durationSeconds,
  Value<String?> summary,
  Value<String?> transcript,
  Value<int?> quizScore,
});
typedef $$SessionsTableUpdateCompanionBuilder = SessionsCompanion Function({
  Value<int> id,
  Value<int> subjectId,
  Value<DateTime> startedAt,
  Value<int> durationSeconds,
  Value<String?> summary,
  Value<String?> transcript,
  Value<int?> quizScore,
});

class $$SessionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SessionsTable,
    Session,
    $$SessionsTableFilterComposer,
    $$SessionsTableOrderingComposer,
    $$SessionsTableCreateCompanionBuilder,
    $$SessionsTableUpdateCompanionBuilder> {
  $$SessionsTableTableManager(_$AppDatabase db, $SessionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$SessionsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$SessionsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> subjectId = const Value.absent(),
            Value<DateTime> startedAt = const Value.absent(),
            Value<int> durationSeconds = const Value.absent(),
            Value<String?> summary = const Value.absent(),
            Value<String?> transcript = const Value.absent(),
            Value<int?> quizScore = const Value.absent(),
          }) =>
              SessionsCompanion(
            id: id,
            subjectId: subjectId,
            startedAt: startedAt,
            durationSeconds: durationSeconds,
            summary: summary,
            transcript: transcript,
            quizScore: quizScore,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int subjectId,
            required DateTime startedAt,
            Value<int> durationSeconds = const Value.absent(),
            Value<String?> summary = const Value.absent(),
            Value<String?> transcript = const Value.absent(),
            Value<int?> quizScore = const Value.absent(),
          }) =>
              SessionsCompanion.insert(
            id: id,
            subjectId: subjectId,
            startedAt: startedAt,
            durationSeconds: durationSeconds,
            summary: summary,
            transcript: transcript,
            quizScore: quizScore,
          ),
        ));
}

class $$SessionsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get startedAt => $state.composableBuilder(
      column: $state.table.startedAt,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get durationSeconds => $state.composableBuilder(
      column: $state.table.durationSeconds,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get summary => $state.composableBuilder(
      column: $state.table.summary,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get transcript => $state.composableBuilder(
      column: $state.table.transcript,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get quizScore => $state.composableBuilder(
      column: $state.table.quizScore,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$SubjectsTableFilterComposer get subjectId {
    final $$SubjectsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.subjectId,
        referencedTable: $state.db.subjects,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$SubjectsTableFilterComposer(ComposerState(
                $state.db, $state.db.subjects, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$SessionsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get startedAt => $state.composableBuilder(
      column: $state.table.startedAt,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get durationSeconds => $state.composableBuilder(
      column: $state.table.durationSeconds,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get summary => $state.composableBuilder(
      column: $state.table.summary,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get transcript => $state.composableBuilder(
      column: $state.table.transcript,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get quizScore => $state.composableBuilder(
      column: $state.table.quizScore,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$SubjectsTableOrderingComposer get subjectId {
    final $$SubjectsTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.subjectId,
        referencedTable: $state.db.subjects,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$SubjectsTableOrderingComposer(ComposerState(
                $state.db, $state.db.subjects, joinBuilder, parentComposers)));
    return composer;
  }
}

typedef $$ConceptsTableCreateCompanionBuilder = ConceptsCompanion Function({
  Value<int> id,
  required int subjectId,
  required String term,
  required String explanation,
  Value<int> masteryLevel,
  Value<DateTime> lastSeen,
});
typedef $$ConceptsTableUpdateCompanionBuilder = ConceptsCompanion Function({
  Value<int> id,
  Value<int> subjectId,
  Value<String> term,
  Value<String> explanation,
  Value<int> masteryLevel,
  Value<DateTime> lastSeen,
});

class $$ConceptsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ConceptsTable,
    Concept,
    $$ConceptsTableFilterComposer,
    $$ConceptsTableOrderingComposer,
    $$ConceptsTableCreateCompanionBuilder,
    $$ConceptsTableUpdateCompanionBuilder> {
  $$ConceptsTableTableManager(_$AppDatabase db, $ConceptsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          filteringComposer:
              $$ConceptsTableFilterComposer(ComposerState(db, table)),
          orderingComposer:
              $$ConceptsTableOrderingComposer(ComposerState(db, table)),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> subjectId = const Value.absent(),
            Value<String> term = const Value.absent(),
            Value<String> explanation = const Value.absent(),
            Value<int> masteryLevel = const Value.absent(),
            Value<DateTime> lastSeen = const Value.absent(),
          }) =>
              ConceptsCompanion(
            id: id,
            subjectId: subjectId,
            term: term,
            explanation: explanation,
            masteryLevel: masteryLevel,
            lastSeen: lastSeen,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int subjectId,
            required String term,
            required String explanation,
            Value<int> masteryLevel = const Value.absent(),
            Value<DateTime> lastSeen = const Value.absent(),
          }) =>
              ConceptsCompanion.insert(
            id: id,
            subjectId: subjectId,
            term: term,
            explanation: explanation,
            masteryLevel: masteryLevel,
            lastSeen: lastSeen,
          ),
        ));
}

class $$ConceptsTableFilterComposer
    extends FilterComposer<_$AppDatabase, $ConceptsTable> {
  $$ConceptsTableFilterComposer(super.$state);
  ColumnFilters<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get term => $state.composableBuilder(
      column: $state.table.term,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<String> get explanation => $state.composableBuilder(
      column: $state.table.explanation,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<int> get masteryLevel => $state.composableBuilder(
      column: $state.table.masteryLevel,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  ColumnFilters<DateTime> get lastSeen => $state.composableBuilder(
      column: $state.table.lastSeen,
      builder: (column, joinBuilders) =>
          ColumnFilters(column, joinBuilders: joinBuilders));

  $$SubjectsTableFilterComposer get subjectId {
    final $$SubjectsTableFilterComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.subjectId,
        referencedTable: $state.db.subjects,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$SubjectsTableFilterComposer(ComposerState(
                $state.db, $state.db.subjects, joinBuilder, parentComposers)));
    return composer;
  }
}

class $$ConceptsTableOrderingComposer
    extends OrderingComposer<_$AppDatabase, $ConceptsTable> {
  $$ConceptsTableOrderingComposer(super.$state);
  ColumnOrderings<int> get id => $state.composableBuilder(
      column: $state.table.id,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get term => $state.composableBuilder(
      column: $state.table.term,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<String> get explanation => $state.composableBuilder(
      column: $state.table.explanation,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<int> get masteryLevel => $state.composableBuilder(
      column: $state.table.masteryLevel,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  ColumnOrderings<DateTime> get lastSeen => $state.composableBuilder(
      column: $state.table.lastSeen,
      builder: (column, joinBuilders) =>
          ColumnOrderings(column, joinBuilders: joinBuilders));

  $$SubjectsTableOrderingComposer get subjectId {
    final $$SubjectsTableOrderingComposer composer = $state.composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.subjectId,
        referencedTable: $state.db.subjects,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder, parentComposers) =>
            $$SubjectsTableOrderingComposer(ComposerState(
                $state.db, $state.db.subjects, joinBuilder, parentComposers)));
    return composer;
  }
}

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SubjectsTableTableManager get subjects =>
      $$SubjectsTableTableManager(_db, _db.subjects);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$ConceptsTableTableManager get concepts =>
      $$ConceptsTableTableManager(_db, _db.concepts);
}
