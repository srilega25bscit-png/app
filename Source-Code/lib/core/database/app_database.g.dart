// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AppNotesTable extends AppNotes with TableInfo<$AppNotesTable, AppNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title, content, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppNote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppNote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AppNotesTable createAlias(String alias) {
    return $AppNotesTable(attachedDatabase, alias);
  }
}

class AppNote extends DataClass implements Insertable<AppNote> {
  final int id;
  final String title;
  final String content;
  final DateTime createdAt;
  const AppNote({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['content'] = Variable<String>(content);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AppNotesCompanion toCompanion(bool nullToAbsent) {
    return AppNotesCompanion(
      id: Value(id),
      title: Value(title),
      content: Value(content),
      createdAt: Value(createdAt),
    );
  }

  factory AppNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppNote(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      content: serializer.fromJson<String>(json['content']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'content': serializer.toJson<String>(content),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AppNote copyWith({
    int? id,
    String? title,
    String? content,
    DateTime? createdAt,
  }) => AppNote(
    id: id ?? this.id,
    title: title ?? this.title,
    content: content ?? this.content,
    createdAt: createdAt ?? this.createdAt,
  );
  AppNote copyWithCompanion(AppNotesCompanion data) {
    return AppNote(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      content: data.content.present ? data.content.value : this.content,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppNote(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, content, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppNote &&
          other.id == this.id &&
          other.title == this.title &&
          other.content == this.content &&
          other.createdAt == this.createdAt);
}

class AppNotesCompanion extends UpdateCompanion<AppNote> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> content;
  final Value<DateTime> createdAt;
  const AppNotesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.content = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AppNotesCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.content = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : title = Value(title);
  static Insertable<AppNote> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? content,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (content != null) 'content': content,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AppNotesCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? content,
    Value<DateTime>? createdAt,
  }) {
    return AppNotesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt ?? this.createdAt,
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
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppNotesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('content: $content, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AppUsersTable extends AppUsers with TableInfo<$AppUsersTable, AppUser> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppUsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 2,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _passwordHashMeta = const VerificationMeta(
    'passwordHash',
  );
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
    'password_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saltMeta = const VerificationMeta('salt');
  @override
  late final GeneratedColumn<String> salt = GeneratedColumn<String>(
    'salt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isEmailVerifiedMeta = const VerificationMeta(
    'isEmailVerified',
  );
  @override
  late final GeneratedColumn<bool> isEmailVerified = GeneratedColumn<bool>(
    'is_email_verified',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_email_verified" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _verificationCodeMeta = const VerificationMeta(
    'verificationCode',
  );
  @override
  late final GeneratedColumn<String> verificationCode = GeneratedColumn<String>(
    'verification_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _resetCodeMeta = const VerificationMeta(
    'resetCode',
  );
  @override
  late final GeneratedColumn<String> resetCode = GeneratedColumn<String>(
    'reset_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fullName,
    email,
    passwordHash,
    salt,
    isEmailVerified,
    verificationCode,
    resetCode,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_users';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppUser> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
        _passwordHashMeta,
        passwordHash.isAcceptableOrUnknown(
          data['password_hash']!,
          _passwordHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordHashMeta);
    }
    if (data.containsKey('salt')) {
      context.handle(
        _saltMeta,
        salt.isAcceptableOrUnknown(data['salt']!, _saltMeta),
      );
    } else if (isInserting) {
      context.missing(_saltMeta);
    }
    if (data.containsKey('is_email_verified')) {
      context.handle(
        _isEmailVerifiedMeta,
        isEmailVerified.isAcceptableOrUnknown(
          data['is_email_verified']!,
          _isEmailVerifiedMeta,
        ),
      );
    }
    if (data.containsKey('verification_code')) {
      context.handle(
        _verificationCodeMeta,
        verificationCode.isAcceptableOrUnknown(
          data['verification_code']!,
          _verificationCodeMeta,
        ),
      );
    }
    if (data.containsKey('reset_code')) {
      context.handle(
        _resetCodeMeta,
        resetCode.isAcceptableOrUnknown(data['reset_code']!, _resetCodeMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppUser map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppUser(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      passwordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_hash'],
      )!,
      salt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}salt'],
      )!,
      isEmailVerified: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_email_verified'],
      )!,
      verificationCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verification_code'],
      ),
      resetCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reset_code'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AppUsersTable createAlias(String alias) {
    return $AppUsersTable(attachedDatabase, alias);
  }
}

class AppUser extends DataClass implements Insertable<AppUser> {
  final int id;
  final String fullName;
  final String email;
  final String passwordHash;
  final String salt;
  final bool isEmailVerified;
  final String? verificationCode;
  final String? resetCode;
  final DateTime createdAt;
  const AppUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.passwordHash,
    required this.salt,
    required this.isEmailVerified,
    this.verificationCode,
    this.resetCode,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['full_name'] = Variable<String>(fullName);
    map['email'] = Variable<String>(email);
    map['password_hash'] = Variable<String>(passwordHash);
    map['salt'] = Variable<String>(salt);
    map['is_email_verified'] = Variable<bool>(isEmailVerified);
    if (!nullToAbsent || verificationCode != null) {
      map['verification_code'] = Variable<String>(verificationCode);
    }
    if (!nullToAbsent || resetCode != null) {
      map['reset_code'] = Variable<String>(resetCode);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AppUsersCompanion toCompanion(bool nullToAbsent) {
    return AppUsersCompanion(
      id: Value(id),
      fullName: Value(fullName),
      email: Value(email),
      passwordHash: Value(passwordHash),
      salt: Value(salt),
      isEmailVerified: Value(isEmailVerified),
      verificationCode: verificationCode == null && nullToAbsent
          ? const Value.absent()
          : Value(verificationCode),
      resetCode: resetCode == null && nullToAbsent
          ? const Value.absent()
          : Value(resetCode),
      createdAt: Value(createdAt),
    );
  }

  factory AppUser.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppUser(
      id: serializer.fromJson<int>(json['id']),
      fullName: serializer.fromJson<String>(json['fullName']),
      email: serializer.fromJson<String>(json['email']),
      passwordHash: serializer.fromJson<String>(json['passwordHash']),
      salt: serializer.fromJson<String>(json['salt']),
      isEmailVerified: serializer.fromJson<bool>(json['isEmailVerified']),
      verificationCode: serializer.fromJson<String?>(json['verificationCode']),
      resetCode: serializer.fromJson<String?>(json['resetCode']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fullName': serializer.toJson<String>(fullName),
      'email': serializer.toJson<String>(email),
      'passwordHash': serializer.toJson<String>(passwordHash),
      'salt': serializer.toJson<String>(salt),
      'isEmailVerified': serializer.toJson<bool>(isEmailVerified),
      'verificationCode': serializer.toJson<String?>(verificationCode),
      'resetCode': serializer.toJson<String?>(resetCode),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AppUser copyWith({
    int? id,
    String? fullName,
    String? email,
    String? passwordHash,
    String? salt,
    bool? isEmailVerified,
    Value<String?> verificationCode = const Value.absent(),
    Value<String?> resetCode = const Value.absent(),
    DateTime? createdAt,
  }) => AppUser(
    id: id ?? this.id,
    fullName: fullName ?? this.fullName,
    email: email ?? this.email,
    passwordHash: passwordHash ?? this.passwordHash,
    salt: salt ?? this.salt,
    isEmailVerified: isEmailVerified ?? this.isEmailVerified,
    verificationCode: verificationCode.present
        ? verificationCode.value
        : this.verificationCode,
    resetCode: resetCode.present ? resetCode.value : this.resetCode,
    createdAt: createdAt ?? this.createdAt,
  );
  AppUser copyWithCompanion(AppUsersCompanion data) {
    return AppUser(
      id: data.id.present ? data.id.value : this.id,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      email: data.email.present ? data.email.value : this.email,
      passwordHash: data.passwordHash.present
          ? data.passwordHash.value
          : this.passwordHash,
      salt: data.salt.present ? data.salt.value : this.salt,
      isEmailVerified: data.isEmailVerified.present
          ? data.isEmailVerified.value
          : this.isEmailVerified,
      verificationCode: data.verificationCode.present
          ? data.verificationCode.value
          : this.verificationCode,
      resetCode: data.resetCode.present ? data.resetCode.value : this.resetCode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppUser(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('email: $email, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('salt: $salt, ')
          ..write('isEmailVerified: $isEmailVerified, ')
          ..write('verificationCode: $verificationCode, ')
          ..write('resetCode: $resetCode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fullName,
    email,
    passwordHash,
    salt,
    isEmailVerified,
    verificationCode,
    resetCode,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppUser &&
          other.id == this.id &&
          other.fullName == this.fullName &&
          other.email == this.email &&
          other.passwordHash == this.passwordHash &&
          other.salt == this.salt &&
          other.isEmailVerified == this.isEmailVerified &&
          other.verificationCode == this.verificationCode &&
          other.resetCode == this.resetCode &&
          other.createdAt == this.createdAt);
}

class AppUsersCompanion extends UpdateCompanion<AppUser> {
  final Value<int> id;
  final Value<String> fullName;
  final Value<String> email;
  final Value<String> passwordHash;
  final Value<String> salt;
  final Value<bool> isEmailVerified;
  final Value<String?> verificationCode;
  final Value<String?> resetCode;
  final Value<DateTime> createdAt;
  const AppUsersCompanion({
    this.id = const Value.absent(),
    this.fullName = const Value.absent(),
    this.email = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.salt = const Value.absent(),
    this.isEmailVerified = const Value.absent(),
    this.verificationCode = const Value.absent(),
    this.resetCode = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AppUsersCompanion.insert({
    this.id = const Value.absent(),
    required String fullName,
    required String email,
    required String passwordHash,
    required String salt,
    this.isEmailVerified = const Value.absent(),
    this.verificationCode = const Value.absent(),
    this.resetCode = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : fullName = Value(fullName),
       email = Value(email),
       passwordHash = Value(passwordHash),
       salt = Value(salt);
  static Insertable<AppUser> custom({
    Expression<int>? id,
    Expression<String>? fullName,
    Expression<String>? email,
    Expression<String>? passwordHash,
    Expression<String>? salt,
    Expression<bool>? isEmailVerified,
    Expression<String>? verificationCode,
    Expression<String>? resetCode,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fullName != null) 'full_name': fullName,
      if (email != null) 'email': email,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (salt != null) 'salt': salt,
      if (isEmailVerified != null) 'is_email_verified': isEmailVerified,
      if (verificationCode != null) 'verification_code': verificationCode,
      if (resetCode != null) 'reset_code': resetCode,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AppUsersCompanion copyWith({
    Value<int>? id,
    Value<String>? fullName,
    Value<String>? email,
    Value<String>? passwordHash,
    Value<String>? salt,
    Value<bool>? isEmailVerified,
    Value<String?>? verificationCode,
    Value<String?>? resetCode,
    Value<DateTime>? createdAt,
  }) {
    return AppUsersCompanion(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
      salt: salt ?? this.salt,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      verificationCode: verificationCode ?? this.verificationCode,
      resetCode: resetCode ?? this.resetCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (salt.present) {
      map['salt'] = Variable<String>(salt.value);
    }
    if (isEmailVerified.present) {
      map['is_email_verified'] = Variable<bool>(isEmailVerified.value);
    }
    if (verificationCode.present) {
      map['verification_code'] = Variable<String>(verificationCode.value);
    }
    if (resetCode.present) {
      map['reset_code'] = Variable<String>(resetCode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppUsersCompanion(')
          ..write('id: $id, ')
          ..write('fullName: $fullName, ')
          ..write('email: $email, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('salt: $salt, ')
          ..write('isEmailVerified: $isEmailVerified, ')
          ..write('verificationCode: $verificationCode, ')
          ..write('resetCode: $resetCode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _dateOfBirthMeta = const VerificationMeta(
    'dateOfBirth',
  );
  @override
  late final GeneratedColumn<String> dateOfBirth = GeneratedColumn<String>(
    'date_of_birth',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _constituencyMeta = const VerificationMeta(
    'constituency',
  );
  @override
  late final GeneratedColumn<String> constituency = GeneratedColumn<String>(
    'constituency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _epicNumberMeta = const VerificationMeta(
    'epicNumber',
  );
  @override
  late final GeneratedColumn<String> epicNumber = GeneratedColumn<String>(
    'epic_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _avatarColorIndexMeta = const VerificationMeta(
    'avatarColorIndex',
  );
  @override
  late final GeneratedColumn<int> avatarColorIndex = GeneratedColumn<int>(
    'avatar_color_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _avatarIconIndexMeta = const VerificationMeta(
    'avatarIconIndex',
  );
  @override
  late final GeneratedColumn<int> avatarIconIndex = GeneratedColumn<int>(
    'avatar_icon_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pollingRemindersMeta = const VerificationMeta(
    'pollingReminders',
  );
  @override
  late final GeneratedColumn<bool> pollingReminders = GeneratedColumn<bool>(
    'polling_reminders',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("polling_reminders" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _electionUpdatesAlertsMeta =
      const VerificationMeta('electionUpdatesAlerts');
  @override
  late final GeneratedColumn<bool> electionUpdatesAlerts =
      GeneratedColumn<bool>(
        'election_updates_alerts',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("election_updates_alerts" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('English'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    email,
    fullName,
    phone,
    dateOfBirth,
    constituency,
    address,
    epicNumber,
    avatarColorIndex,
    avatarIconIndex,
    pollingReminders,
    electionUpdatesAlerts,
    language,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('date_of_birth')) {
      context.handle(
        _dateOfBirthMeta,
        dateOfBirth.isAcceptableOrUnknown(
          data['date_of_birth']!,
          _dateOfBirthMeta,
        ),
      );
    }
    if (data.containsKey('constituency')) {
      context.handle(
        _constituencyMeta,
        constituency.isAcceptableOrUnknown(
          data['constituency']!,
          _constituencyMeta,
        ),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('epic_number')) {
      context.handle(
        _epicNumberMeta,
        epicNumber.isAcceptableOrUnknown(data['epic_number']!, _epicNumberMeta),
      );
    }
    if (data.containsKey('avatar_color_index')) {
      context.handle(
        _avatarColorIndexMeta,
        avatarColorIndex.isAcceptableOrUnknown(
          data['avatar_color_index']!,
          _avatarColorIndexMeta,
        ),
      );
    }
    if (data.containsKey('avatar_icon_index')) {
      context.handle(
        _avatarIconIndexMeta,
        avatarIconIndex.isAcceptableOrUnknown(
          data['avatar_icon_index']!,
          _avatarIconIndexMeta,
        ),
      );
    }
    if (data.containsKey('polling_reminders')) {
      context.handle(
        _pollingRemindersMeta,
        pollingReminders.isAcceptableOrUnknown(
          data['polling_reminders']!,
          _pollingRemindersMeta,
        ),
      );
    }
    if (data.containsKey('election_updates_alerts')) {
      context.handle(
        _electionUpdatesAlertsMeta,
        electionUpdatesAlerts.isAcceptableOrUnknown(
          data['election_updates_alerts']!,
          _electionUpdatesAlertsMeta,
        ),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      dateOfBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_of_birth'],
      )!,
      constituency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}constituency'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      epicNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}epic_number'],
      )!,
      avatarColorIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}avatar_color_index'],
      )!,
      avatarIconIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}avatar_icon_index'],
      )!,
      pollingReminders: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}polling_reminders'],
      )!,
      electionUpdatesAlerts: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}election_updates_alerts'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final int id;
  final String email;
  final String fullName;
  final String phone;
  final String dateOfBirth;
  final String constituency;
  final String address;
  final String epicNumber;
  final int avatarColorIndex;
  final int avatarIconIndex;
  final bool pollingReminders;
  final bool electionUpdatesAlerts;
  final String language;
  final DateTime updatedAt;
  const UserProfile({
    required this.id,
    required this.email,
    required this.fullName,
    required this.phone,
    required this.dateOfBirth,
    required this.constituency,
    required this.address,
    required this.epicNumber,
    required this.avatarColorIndex,
    required this.avatarIconIndex,
    required this.pollingReminders,
    required this.electionUpdatesAlerts,
    required this.language,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['email'] = Variable<String>(email);
    map['full_name'] = Variable<String>(fullName);
    map['phone'] = Variable<String>(phone);
    map['date_of_birth'] = Variable<String>(dateOfBirth);
    map['constituency'] = Variable<String>(constituency);
    map['address'] = Variable<String>(address);
    map['epic_number'] = Variable<String>(epicNumber);
    map['avatar_color_index'] = Variable<int>(avatarColorIndex);
    map['avatar_icon_index'] = Variable<int>(avatarIconIndex);
    map['polling_reminders'] = Variable<bool>(pollingReminders);
    map['election_updates_alerts'] = Variable<bool>(electionUpdatesAlerts);
    map['language'] = Variable<String>(language);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      email: Value(email),
      fullName: Value(fullName),
      phone: Value(phone),
      dateOfBirth: Value(dateOfBirth),
      constituency: Value(constituency),
      address: Value(address),
      epicNumber: Value(epicNumber),
      avatarColorIndex: Value(avatarColorIndex),
      avatarIconIndex: Value(avatarIconIndex),
      pollingReminders: Value(pollingReminders),
      electionUpdatesAlerts: Value(electionUpdatesAlerts),
      language: Value(language),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      id: serializer.fromJson<int>(json['id']),
      email: serializer.fromJson<String>(json['email']),
      fullName: serializer.fromJson<String>(json['fullName']),
      phone: serializer.fromJson<String>(json['phone']),
      dateOfBirth: serializer.fromJson<String>(json['dateOfBirth']),
      constituency: serializer.fromJson<String>(json['constituency']),
      address: serializer.fromJson<String>(json['address']),
      epicNumber: serializer.fromJson<String>(json['epicNumber']),
      avatarColorIndex: serializer.fromJson<int>(json['avatarColorIndex']),
      avatarIconIndex: serializer.fromJson<int>(json['avatarIconIndex']),
      pollingReminders: serializer.fromJson<bool>(json['pollingReminders']),
      electionUpdatesAlerts: serializer.fromJson<bool>(
        json['electionUpdatesAlerts'],
      ),
      language: serializer.fromJson<String>(json['language']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'email': serializer.toJson<String>(email),
      'fullName': serializer.toJson<String>(fullName),
      'phone': serializer.toJson<String>(phone),
      'dateOfBirth': serializer.toJson<String>(dateOfBirth),
      'constituency': serializer.toJson<String>(constituency),
      'address': serializer.toJson<String>(address),
      'epicNumber': serializer.toJson<String>(epicNumber),
      'avatarColorIndex': serializer.toJson<int>(avatarColorIndex),
      'avatarIconIndex': serializer.toJson<int>(avatarIconIndex),
      'pollingReminders': serializer.toJson<bool>(pollingReminders),
      'electionUpdatesAlerts': serializer.toJson<bool>(electionUpdatesAlerts),
      'language': serializer.toJson<String>(language),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserProfile copyWith({
    int? id,
    String? email,
    String? fullName,
    String? phone,
    String? dateOfBirth,
    String? constituency,
    String? address,
    String? epicNumber,
    int? avatarColorIndex,
    int? avatarIconIndex,
    bool? pollingReminders,
    bool? electionUpdatesAlerts,
    String? language,
    DateTime? updatedAt,
  }) => UserProfile(
    id: id ?? this.id,
    email: email ?? this.email,
    fullName: fullName ?? this.fullName,
    phone: phone ?? this.phone,
    dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    constituency: constituency ?? this.constituency,
    address: address ?? this.address,
    epicNumber: epicNumber ?? this.epicNumber,
    avatarColorIndex: avatarColorIndex ?? this.avatarColorIndex,
    avatarIconIndex: avatarIconIndex ?? this.avatarIconIndex,
    pollingReminders: pollingReminders ?? this.pollingReminders,
    electionUpdatesAlerts: electionUpdatesAlerts ?? this.electionUpdatesAlerts,
    language: language ?? this.language,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserProfile copyWithCompanion(UserProfilesCompanion data) {
    return UserProfile(
      id: data.id.present ? data.id.value : this.id,
      email: data.email.present ? data.email.value : this.email,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      phone: data.phone.present ? data.phone.value : this.phone,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      constituency: data.constituency.present
          ? data.constituency.value
          : this.constituency,
      address: data.address.present ? data.address.value : this.address,
      epicNumber: data.epicNumber.present
          ? data.epicNumber.value
          : this.epicNumber,
      avatarColorIndex: data.avatarColorIndex.present
          ? data.avatarColorIndex.value
          : this.avatarColorIndex,
      avatarIconIndex: data.avatarIconIndex.present
          ? data.avatarIconIndex.value
          : this.avatarIconIndex,
      pollingReminders: data.pollingReminders.present
          ? data.pollingReminders.value
          : this.pollingReminders,
      electionUpdatesAlerts: data.electionUpdatesAlerts.present
          ? data.electionUpdatesAlerts.value
          : this.electionUpdatesAlerts,
      language: data.language.present ? data.language.value : this.language,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('constituency: $constituency, ')
          ..write('address: $address, ')
          ..write('epicNumber: $epicNumber, ')
          ..write('avatarColorIndex: $avatarColorIndex, ')
          ..write('avatarIconIndex: $avatarIconIndex, ')
          ..write('pollingReminders: $pollingReminders, ')
          ..write('electionUpdatesAlerts: $electionUpdatesAlerts, ')
          ..write('language: $language, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    email,
    fullName,
    phone,
    dateOfBirth,
    constituency,
    address,
    epicNumber,
    avatarColorIndex,
    avatarIconIndex,
    pollingReminders,
    electionUpdatesAlerts,
    language,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.id == this.id &&
          other.email == this.email &&
          other.fullName == this.fullName &&
          other.phone == this.phone &&
          other.dateOfBirth == this.dateOfBirth &&
          other.constituency == this.constituency &&
          other.address == this.address &&
          other.epicNumber == this.epicNumber &&
          other.avatarColorIndex == this.avatarColorIndex &&
          other.avatarIconIndex == this.avatarIconIndex &&
          other.pollingReminders == this.pollingReminders &&
          other.electionUpdatesAlerts == this.electionUpdatesAlerts &&
          other.language == this.language &&
          other.updatedAt == this.updatedAt);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfile> {
  final Value<int> id;
  final Value<String> email;
  final Value<String> fullName;
  final Value<String> phone;
  final Value<String> dateOfBirth;
  final Value<String> constituency;
  final Value<String> address;
  final Value<String> epicNumber;
  final Value<int> avatarColorIndex;
  final Value<int> avatarIconIndex;
  final Value<bool> pollingReminders;
  final Value<bool> electionUpdatesAlerts;
  final Value<String> language;
  final Value<DateTime> updatedAt;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.email = const Value.absent(),
    this.fullName = const Value.absent(),
    this.phone = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.constituency = const Value.absent(),
    this.address = const Value.absent(),
    this.epicNumber = const Value.absent(),
    this.avatarColorIndex = const Value.absent(),
    this.avatarIconIndex = const Value.absent(),
    this.pollingReminders = const Value.absent(),
    this.electionUpdatesAlerts = const Value.absent(),
    this.language = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    this.id = const Value.absent(),
    required String email,
    this.fullName = const Value.absent(),
    this.phone = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.constituency = const Value.absent(),
    this.address = const Value.absent(),
    this.epicNumber = const Value.absent(),
    this.avatarColorIndex = const Value.absent(),
    this.avatarIconIndex = const Value.absent(),
    this.pollingReminders = const Value.absent(),
    this.electionUpdatesAlerts = const Value.absent(),
    this.language = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : email = Value(email);
  static Insertable<UserProfile> custom({
    Expression<int>? id,
    Expression<String>? email,
    Expression<String>? fullName,
    Expression<String>? phone,
    Expression<String>? dateOfBirth,
    Expression<String>? constituency,
    Expression<String>? address,
    Expression<String>? epicNumber,
    Expression<int>? avatarColorIndex,
    Expression<int>? avatarIconIndex,
    Expression<bool>? pollingReminders,
    Expression<bool>? electionUpdatesAlerts,
    Expression<String>? language,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (email != null) 'email': email,
      if (fullName != null) 'full_name': fullName,
      if (phone != null) 'phone': phone,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (constituency != null) 'constituency': constituency,
      if (address != null) 'address': address,
      if (epicNumber != null) 'epic_number': epicNumber,
      if (avatarColorIndex != null) 'avatar_color_index': avatarColorIndex,
      if (avatarIconIndex != null) 'avatar_icon_index': avatarIconIndex,
      if (pollingReminders != null) 'polling_reminders': pollingReminders,
      if (electionUpdatesAlerts != null)
        'election_updates_alerts': electionUpdatesAlerts,
      if (language != null) 'language': language,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserProfilesCompanion copyWith({
    Value<int>? id,
    Value<String>? email,
    Value<String>? fullName,
    Value<String>? phone,
    Value<String>? dateOfBirth,
    Value<String>? constituency,
    Value<String>? address,
    Value<String>? epicNumber,
    Value<int>? avatarColorIndex,
    Value<int>? avatarIconIndex,
    Value<bool>? pollingReminders,
    Value<bool>? electionUpdatesAlerts,
    Value<String>? language,
    Value<DateTime>? updatedAt,
  }) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      constituency: constituency ?? this.constituency,
      address: address ?? this.address,
      epicNumber: epicNumber ?? this.epicNumber,
      avatarColorIndex: avatarColorIndex ?? this.avatarColorIndex,
      avatarIconIndex: avatarIconIndex ?? this.avatarIconIndex,
      pollingReminders: pollingReminders ?? this.pollingReminders,
      electionUpdatesAlerts:
          electionUpdatesAlerts ?? this.electionUpdatesAlerts,
      language: language ?? this.language,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<String>(dateOfBirth.value);
    }
    if (constituency.present) {
      map['constituency'] = Variable<String>(constituency.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (epicNumber.present) {
      map['epic_number'] = Variable<String>(epicNumber.value);
    }
    if (avatarColorIndex.present) {
      map['avatar_color_index'] = Variable<int>(avatarColorIndex.value);
    }
    if (avatarIconIndex.present) {
      map['avatar_icon_index'] = Variable<int>(avatarIconIndex.value);
    }
    if (pollingReminders.present) {
      map['polling_reminders'] = Variable<bool>(pollingReminders.value);
    }
    if (electionUpdatesAlerts.present) {
      map['election_updates_alerts'] = Variable<bool>(
        electionUpdatesAlerts.value,
      );
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('fullName: $fullName, ')
          ..write('phone: $phone, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('constituency: $constituency, ')
          ..write('address: $address, ')
          ..write('epicNumber: $epicNumber, ')
          ..write('avatarColorIndex: $avatarColorIndex, ')
          ..write('avatarIconIndex: $avatarIconIndex, ')
          ..write('pollingReminders: $pollingReminders, ')
          ..write('electionUpdatesAlerts: $electionUpdatesAlerts, ')
          ..write('language: $language, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SavedBookmarksTable extends SavedBookmarks
    with TableInfo<$SavedBookmarksTable, SavedBookmark> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedBookmarksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtitleMeta = const VerificationMeta(
    'subtitle',
  );
  @override
  late final GeneratedColumn<String> subtitle = GeneratedColumn<String>(
    'subtitle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Awareness'),
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('/awareness'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    title,
    subtitle,
    category,
    route,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_bookmarks';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedBookmark> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('subtitle')) {
      context.handle(
        _subtitleMeta,
        subtitle.isAcceptableOrUnknown(data['subtitle']!, _subtitleMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedBookmark map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedBookmark(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      subtitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtitle'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SavedBookmarksTable createAlias(String alias) {
    return $SavedBookmarksTable(attachedDatabase, alias);
  }
}

class SavedBookmark extends DataClass implements Insertable<SavedBookmark> {
  final int id;
  final String itemId;
  final String title;
  final String subtitle;
  final String category;
  final String route;
  final DateTime createdAt;
  const SavedBookmark({
    required this.id,
    required this.itemId,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.route,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<String>(itemId);
    map['title'] = Variable<String>(title);
    map['subtitle'] = Variable<String>(subtitle);
    map['category'] = Variable<String>(category);
    map['route'] = Variable<String>(route);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SavedBookmarksCompanion toCompanion(bool nullToAbsent) {
    return SavedBookmarksCompanion(
      id: Value(id),
      itemId: Value(itemId),
      title: Value(title),
      subtitle: Value(subtitle),
      category: Value(category),
      route: Value(route),
      createdAt: Value(createdAt),
    );
  }

  factory SavedBookmark.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedBookmark(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<String>(json['itemId']),
      title: serializer.fromJson<String>(json['title']),
      subtitle: serializer.fromJson<String>(json['subtitle']),
      category: serializer.fromJson<String>(json['category']),
      route: serializer.fromJson<String>(json['route']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<String>(itemId),
      'title': serializer.toJson<String>(title),
      'subtitle': serializer.toJson<String>(subtitle),
      'category': serializer.toJson<String>(category),
      'route': serializer.toJson<String>(route),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SavedBookmark copyWith({
    int? id,
    String? itemId,
    String? title,
    String? subtitle,
    String? category,
    String? route,
    DateTime? createdAt,
  }) => SavedBookmark(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    title: title ?? this.title,
    subtitle: subtitle ?? this.subtitle,
    category: category ?? this.category,
    route: route ?? this.route,
    createdAt: createdAt ?? this.createdAt,
  );
  SavedBookmark copyWithCompanion(SavedBookmarksCompanion data) {
    return SavedBookmark(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      title: data.title.present ? data.title.value : this.title,
      subtitle: data.subtitle.present ? data.subtitle.value : this.subtitle,
      category: data.category.present ? data.category.value : this.category,
      route: data.route.present ? data.route.value : this.route,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedBookmark(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('title: $title, ')
          ..write('subtitle: $subtitle, ')
          ..write('category: $category, ')
          ..write('route: $route, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, itemId, title, subtitle, category, route, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedBookmark &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.title == this.title &&
          other.subtitle == this.subtitle &&
          other.category == this.category &&
          other.route == this.route &&
          other.createdAt == this.createdAt);
}

class SavedBookmarksCompanion extends UpdateCompanion<SavedBookmark> {
  final Value<int> id;
  final Value<String> itemId;
  final Value<String> title;
  final Value<String> subtitle;
  final Value<String> category;
  final Value<String> route;
  final Value<DateTime> createdAt;
  const SavedBookmarksCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.title = const Value.absent(),
    this.subtitle = const Value.absent(),
    this.category = const Value.absent(),
    this.route = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SavedBookmarksCompanion.insert({
    this.id = const Value.absent(),
    required String itemId,
    required String title,
    this.subtitle = const Value.absent(),
    this.category = const Value.absent(),
    this.route = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : itemId = Value(itemId),
       title = Value(title);
  static Insertable<SavedBookmark> custom({
    Expression<int>? id,
    Expression<String>? itemId,
    Expression<String>? title,
    Expression<String>? subtitle,
    Expression<String>? category,
    Expression<String>? route,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (title != null) 'title': title,
      if (subtitle != null) 'subtitle': subtitle,
      if (category != null) 'category': category,
      if (route != null) 'route': route,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SavedBookmarksCompanion copyWith({
    Value<int>? id,
    Value<String>? itemId,
    Value<String>? title,
    Value<String>? subtitle,
    Value<String>? category,
    Value<String>? route,
    Value<DateTime>? createdAt,
  }) {
    return SavedBookmarksCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      category: category ?? this.category,
      route: route ?? this.route,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (subtitle.present) {
      map['subtitle'] = Variable<String>(subtitle.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedBookmarksCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('title: $title, ')
          ..write('subtitle: $subtitle, ')
          ..write('category: $category, ')
          ..write('route: $route, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ManagedContentTable extends ManagedContent
    with TableInfo<$ManagedContentTable, ManagedContentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ManagedContentTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('General'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    type,
    title,
    body,
    category,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'managed_content';
  @override
  VerificationContext validateIntegrity(
    Insertable<ManagedContentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ManagedContentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ManagedContentData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ManagedContentTable createAlias(String alias) {
    return $ManagedContentTable(attachedDatabase, alias);
  }
}

class ManagedContentData extends DataClass
    implements Insertable<ManagedContentData> {
  final int id;
  final String itemId;
  final String type;
  final String title;
  final String body;
  final String category;
  final String updatedAt;
  const ManagedContentData({
    required this.id,
    required this.itemId,
    required this.type,
    required this.title,
    required this.body,
    required this.category,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<String>(itemId);
    map['type'] = Variable<String>(type);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['category'] = Variable<String>(category);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  ManagedContentCompanion toCompanion(bool nullToAbsent) {
    return ManagedContentCompanion(
      id: Value(id),
      itemId: Value(itemId),
      type: Value(type),
      title: Value(title),
      body: Value(body),
      category: Value(category),
      updatedAt: Value(updatedAt),
    );
  }

  factory ManagedContentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ManagedContentData(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<String>(json['itemId']),
      type: serializer.fromJson<String>(json['type']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      category: serializer.fromJson<String>(json['category']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<String>(itemId),
      'type': serializer.toJson<String>(type),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'category': serializer.toJson<String>(category),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  ManagedContentData copyWith({
    int? id,
    String? itemId,
    String? type,
    String? title,
    String? body,
    String? category,
    String? updatedAt,
  }) => ManagedContentData(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    type: type ?? this.type,
    title: title ?? this.title,
    body: body ?? this.body,
    category: category ?? this.category,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ManagedContentData copyWithCompanion(ManagedContentCompanion data) {
    return ManagedContentData(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      type: data.type.present ? data.type.value : this.type,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      category: data.category.present ? data.category.value : this.category,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ManagedContentData(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('category: $category, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, itemId, type, title, body, category, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ManagedContentData &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.type == this.type &&
          other.title == this.title &&
          other.body == this.body &&
          other.category == this.category &&
          other.updatedAt == this.updatedAt);
}

class ManagedContentCompanion extends UpdateCompanion<ManagedContentData> {
  final Value<int> id;
  final Value<String> itemId;
  final Value<String> type;
  final Value<String> title;
  final Value<String> body;
  final Value<String> category;
  final Value<String> updatedAt;
  const ManagedContentCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.type = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.category = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ManagedContentCompanion.insert({
    this.id = const Value.absent(),
    required String itemId,
    required String type,
    required String title,
    required String body,
    this.category = const Value.absent(),
    required String updatedAt,
  }) : itemId = Value(itemId),
       type = Value(type),
       title = Value(title),
       body = Value(body),
       updatedAt = Value(updatedAt);
  static Insertable<ManagedContentData> custom({
    Expression<int>? id,
    Expression<String>? itemId,
    Expression<String>? type,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? category,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (type != null) 'type': type,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (category != null) 'category': category,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ManagedContentCompanion copyWith({
    Value<int>? id,
    Value<String>? itemId,
    Value<String>? type,
    Value<String>? title,
    Value<String>? body,
    Value<String>? category,
    Value<String>? updatedAt,
  }) {
    return ManagedContentCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      type: type ?? this.type,
      title: title ?? this.title,
      body: body ?? this.body,
      category: category ?? this.category,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ManagedContentCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('type: $type, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('category: $category, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsStoreTable extends AppSettingsStore
    with TableInfo<$AppSettingsStoreTable, AppSettingsStoreData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsStoreTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _settingKeyMeta = const VerificationMeta(
    'settingKey',
  );
  @override
  late final GeneratedColumn<String> settingKey = GeneratedColumn<String>(
    'setting_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _settingValueMeta = const VerificationMeta(
    'settingValue',
  );
  @override
  late final GeneratedColumn<String> settingValue = GeneratedColumn<String>(
    'setting_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [settingKey, settingValue, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings_store';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingsStoreData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('setting_key')) {
      context.handle(
        _settingKeyMeta,
        settingKey.isAcceptableOrUnknown(data['setting_key']!, _settingKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_settingKeyMeta);
    }
    if (data.containsKey('setting_value')) {
      context.handle(
        _settingValueMeta,
        settingValue.isAcceptableOrUnknown(
          data['setting_value']!,
          _settingValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_settingValueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {settingKey};
  @override
  AppSettingsStoreData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingsStoreData(
      settingKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting_key'],
      )!,
      settingValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}setting_value'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppSettingsStoreTable createAlias(String alias) {
    return $AppSettingsStoreTable(attachedDatabase, alias);
  }
}

class AppSettingsStoreData extends DataClass
    implements Insertable<AppSettingsStoreData> {
  final String settingKey;
  final String settingValue;
  final DateTime updatedAt;
  const AppSettingsStoreData({
    required this.settingKey,
    required this.settingValue,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['setting_key'] = Variable<String>(settingKey);
    map['setting_value'] = Variable<String>(settingValue);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppSettingsStoreCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsStoreCompanion(
      settingKey: Value(settingKey),
      settingValue: Value(settingValue),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppSettingsStoreData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingsStoreData(
      settingKey: serializer.fromJson<String>(json['settingKey']),
      settingValue: serializer.fromJson<String>(json['settingValue']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'settingKey': serializer.toJson<String>(settingKey),
      'settingValue': serializer.toJson<String>(settingValue),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppSettingsStoreData copyWith({
    String? settingKey,
    String? settingValue,
    DateTime? updatedAt,
  }) => AppSettingsStoreData(
    settingKey: settingKey ?? this.settingKey,
    settingValue: settingValue ?? this.settingValue,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppSettingsStoreData copyWithCompanion(AppSettingsStoreCompanion data) {
    return AppSettingsStoreData(
      settingKey: data.settingKey.present
          ? data.settingKey.value
          : this.settingKey,
      settingValue: data.settingValue.present
          ? data.settingValue.value
          : this.settingValue,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsStoreData(')
          ..write('settingKey: $settingKey, ')
          ..write('settingValue: $settingValue, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(settingKey, settingValue, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingsStoreData &&
          other.settingKey == this.settingKey &&
          other.settingValue == this.settingValue &&
          other.updatedAt == this.updatedAt);
}

class AppSettingsStoreCompanion extends UpdateCompanion<AppSettingsStoreData> {
  final Value<String> settingKey;
  final Value<String> settingValue;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AppSettingsStoreCompanion({
    this.settingKey = const Value.absent(),
    this.settingValue = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsStoreCompanion.insert({
    required String settingKey,
    required String settingValue,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : settingKey = Value(settingKey),
       settingValue = Value(settingValue);
  static Insertable<AppSettingsStoreData> custom({
    Expression<String>? settingKey,
    Expression<String>? settingValue,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (settingKey != null) 'setting_key': settingKey,
      if (settingValue != null) 'setting_value': settingValue,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsStoreCompanion copyWith({
    Value<String>? settingKey,
    Value<String>? settingValue,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AppSettingsStoreCompanion(
      settingKey: settingKey ?? this.settingKey,
      settingValue: settingValue ?? this.settingValue,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (settingKey.present) {
      map['setting_key'] = Variable<String>(settingKey.value);
    }
    if (settingValue.present) {
      map['setting_value'] = Variable<String>(settingValue.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsStoreCompanion(')
          ..write('settingKey: $settingKey, ')
          ..write('settingValue: $settingValue, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AppNotesTable appNotes = $AppNotesTable(this);
  late final $AppUsersTable appUsers = $AppUsersTable(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $SavedBookmarksTable savedBookmarks = $SavedBookmarksTable(this);
  late final $ManagedContentTable managedContent = $ManagedContentTable(this);
  late final $AppSettingsStoreTable appSettingsStore = $AppSettingsStoreTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    appNotes,
    appUsers,
    userProfiles,
    savedBookmarks,
    managedContent,
    appSettingsStore,
  ];
}

typedef $$AppNotesTableCreateCompanionBuilder = AppNotesCompanion Function({
  Value<int> id,
  required String title,
  Value<String> content,
  Value<DateTime> createdAt,
});
typedef $$AppNotesTableUpdateCompanionBuilder = AppNotesCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String> content,
  Value<DateTime> createdAt,
});

class $$AppNotesTableFilterComposer
    extends Composer<_$AppDatabase, $AppNotesTable> {
  $$AppNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $AppNotesTable> {
  $$AppNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppNotesTable> {
  $$AppNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AppNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppNotesTable,
          AppNote,
          $$AppNotesTableFilterComposer,
          $$AppNotesTableOrderingComposer,
          $$AppNotesTableAnnotationComposer,
          $$AppNotesTableCreateCompanionBuilder,
          $$AppNotesTableUpdateCompanionBuilder,
          (AppNote, BaseReferences<_$AppDatabase, $AppNotesTable, AppNote>),
          AppNote,
          PrefetchHooks Function()
        > {
  $$AppNotesTableTableManager(_$AppDatabase db, $AppNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AppNotesCompanion(
                id: id,
                title: title,
                content: content,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<String> content = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AppNotesCompanion.insert(
                id: id,
                title: title,
                content: content,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppNotesTable, AppNote>(table),
                  BaseReferences<_$AppDatabase, $AppNotesTable, AppNote>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppNotesTable,
      AppNote,
      $$AppNotesTableFilterComposer,
      $$AppNotesTableOrderingComposer,
      $$AppNotesTableAnnotationComposer,
      $$AppNotesTableCreateCompanionBuilder,
      $$AppNotesTableUpdateCompanionBuilder,
      (AppNote, BaseReferences<_$AppDatabase, $AppNotesTable, AppNote>),
      AppNote,
      PrefetchHooks Function()
    >;
typedef $$AppUsersTableCreateCompanionBuilder = AppUsersCompanion Function({
  Value<int> id,
  required String fullName,
  required String email,
  required String passwordHash,
  required String salt,
  Value<bool> isEmailVerified,
  Value<String?> verificationCode,
  Value<String?> resetCode,
  Value<DateTime> createdAt,
});
typedef $$AppUsersTableUpdateCompanionBuilder = AppUsersCompanion Function({
  Value<int> id,
  Value<String> fullName,
  Value<String> email,
  Value<String> passwordHash,
  Value<String> salt,
  Value<bool> isEmailVerified,
  Value<String?> verificationCode,
  Value<String?> resetCode,
  Value<DateTime> createdAt,
});

class $$AppUsersTableFilterComposer
    extends Composer<_$AppDatabase, $AppUsersTable> {
  $$AppUsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEmailVerified => $composableBuilder(
    column: $table.isEmailVerified,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verificationCode => $composableBuilder(
    column: $table.verificationCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resetCode => $composableBuilder(
    column: $table.resetCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppUsersTableOrderingComposer
    extends Composer<_$AppDatabase, $AppUsersTable> {
  $$AppUsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEmailVerified => $composableBuilder(
    column: $table.isEmailVerified,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verificationCode => $composableBuilder(
    column: $table.verificationCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resetCode => $composableBuilder(
    column: $table.resetCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppUsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppUsersTable> {
  $$AppUsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get salt =>
      $composableBuilder(column: $table.salt, builder: (column) => column);

  GeneratedColumn<bool> get isEmailVerified => $composableBuilder(
    column: $table.isEmailVerified,
    builder: (column) => column,
  );

  GeneratedColumn<String> get verificationCode => $composableBuilder(
    column: $table.verificationCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get resetCode =>
      $composableBuilder(column: $table.resetCode, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AppUsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppUsersTable,
          AppUser,
          $$AppUsersTableFilterComposer,
          $$AppUsersTableOrderingComposer,
          $$AppUsersTableAnnotationComposer,
          $$AppUsersTableCreateCompanionBuilder,
          $$AppUsersTableUpdateCompanionBuilder,
          (AppUser, BaseReferences<_$AppDatabase, $AppUsersTable, AppUser>),
          AppUser,
          PrefetchHooks Function()
        > {
  $$AppUsersTableTableManager(_$AppDatabase db, $AppUsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppUsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppUsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppUsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> passwordHash = const Value.absent(),
                Value<String> salt = const Value.absent(),
                Value<bool> isEmailVerified = const Value.absent(),
                Value<String?> verificationCode = const Value.absent(),
                Value<String?> resetCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AppUsersCompanion(
                id: id,
                fullName: fullName,
                email: email,
                passwordHash: passwordHash,
                salt: salt,
                isEmailVerified: isEmailVerified,
                verificationCode: verificationCode,
                resetCode: resetCode,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String fullName,
                required String email,
                required String passwordHash,
                required String salt,
                Value<bool> isEmailVerified = const Value.absent(),
                Value<String?> verificationCode = const Value.absent(),
                Value<String?> resetCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => AppUsersCompanion.insert(
                id: id,
                fullName: fullName,
                email: email,
                passwordHash: passwordHash,
                salt: salt,
                isEmailVerified: isEmailVerified,
                verificationCode: verificationCode,
                resetCode: resetCode,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppUsersTable, AppUser>(table),
                  BaseReferences<_$AppDatabase, $AppUsersTable, AppUser>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppUsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppUsersTable,
      AppUser,
      $$AppUsersTableFilterComposer,
      $$AppUsersTableOrderingComposer,
      $$AppUsersTableAnnotationComposer,
      $$AppUsersTableCreateCompanionBuilder,
      $$AppUsersTableUpdateCompanionBuilder,
      (AppUser, BaseReferences<_$AppDatabase, $AppUsersTable, AppUser>),
      AppUser,
      PrefetchHooks Function()
    >;
typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      required String email,
      Value<String> fullName,
      Value<String> phone,
      Value<String> dateOfBirth,
      Value<String> constituency,
      Value<String> address,
      Value<String> epicNumber,
      Value<int> avatarColorIndex,
      Value<int> avatarIconIndex,
      Value<bool> pollingReminders,
      Value<bool> electionUpdatesAlerts,
      Value<String> language,
      Value<DateTime> updatedAt,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<String> email,
      Value<String> fullName,
      Value<String> phone,
      Value<String> dateOfBirth,
      Value<String> constituency,
      Value<String> address,
      Value<String> epicNumber,
      Value<int> avatarColorIndex,
      Value<int> avatarIconIndex,
      Value<bool> pollingReminders,
      Value<bool> electionUpdatesAlerts,
      Value<String> language,
      Value<DateTime> updatedAt,
    });

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get constituency => $composableBuilder(
    column: $table.constituency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get epicNumber => $composableBuilder(
    column: $table.epicNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get avatarColorIndex => $composableBuilder(
    column: $table.avatarColorIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get avatarIconIndex => $composableBuilder(
    column: $table.avatarIconIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pollingReminders => $composableBuilder(
    column: $table.pollingReminders,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get electionUpdatesAlerts => $composableBuilder(
    column: $table.electionUpdatesAlerts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get constituency => $composableBuilder(
    column: $table.constituency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get epicNumber => $composableBuilder(
    column: $table.epicNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get avatarColorIndex => $composableBuilder(
    column: $table.avatarColorIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get avatarIconIndex => $composableBuilder(
    column: $table.avatarIconIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pollingReminders => $composableBuilder(
    column: $table.pollingReminders,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get electionUpdatesAlerts => $composableBuilder(
    column: $table.electionUpdatesAlerts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => column,
  );

  GeneratedColumn<String> get constituency => $composableBuilder(
    column: $table.constituency,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get epicNumber => $composableBuilder(
    column: $table.epicNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get avatarColorIndex => $composableBuilder(
    column: $table.avatarColorIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get avatarIconIndex => $composableBuilder(
    column: $table.avatarIconIndex,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pollingReminders => $composableBuilder(
    column: $table.pollingReminders,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get electionUpdatesAlerts => $composableBuilder(
    column: $table.electionUpdatesAlerts,
    builder: (column) => column,
  );

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTable,
          UserProfile,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (
            UserProfile,
            BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
          ),
          UserProfile,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> dateOfBirth = const Value.absent(),
                Value<String> constituency = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> epicNumber = const Value.absent(),
                Value<int> avatarColorIndex = const Value.absent(),
                Value<int> avatarIconIndex = const Value.absent(),
                Value<bool> pollingReminders = const Value.absent(),
                Value<bool> electionUpdatesAlerts = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => UserProfilesCompanion(
                id: id,
                email: email,
                fullName: fullName,
                phone: phone,
                dateOfBirth: dateOfBirth,
                constituency: constituency,
                address: address,
                epicNumber: epicNumber,
                avatarColorIndex: avatarColorIndex,
                avatarIconIndex: avatarIconIndex,
                pollingReminders: pollingReminders,
                electionUpdatesAlerts: electionUpdatesAlerts,
                language: language,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String email,
                Value<String> fullName = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> dateOfBirth = const Value.absent(),
                Value<String> constituency = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> epicNumber = const Value.absent(),
                Value<int> avatarColorIndex = const Value.absent(),
                Value<int> avatarIconIndex = const Value.absent(),
                Value<bool> pollingReminders = const Value.absent(),
                Value<bool> electionUpdatesAlerts = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                id: id,
                email: email,
                fullName: fullName,
                phone: phone,
                dateOfBirth: dateOfBirth,
                constituency: constituency,
                address: address,
                epicNumber: epicNumber,
                avatarColorIndex: avatarColorIndex,
                avatarIconIndex: avatarIconIndex,
                pollingReminders: pollingReminders,
                electionUpdatesAlerts: electionUpdatesAlerts,
                language: language,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserProfilesTable, UserProfile>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserProfilesTable,
                    UserProfile
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTable,
      UserProfile,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (
        UserProfile,
        BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
      ),
      UserProfile,
      PrefetchHooks Function()
    >;
typedef $$SavedBookmarksTableCreateCompanionBuilder =
    SavedBookmarksCompanion Function({
      Value<int> id,
      required String itemId,
      required String title,
      Value<String> subtitle,
      Value<String> category,
      Value<String> route,
      Value<DateTime> createdAt,
    });
typedef $$SavedBookmarksTableUpdateCompanionBuilder =
    SavedBookmarksCompanion Function({
      Value<int> id,
      Value<String> itemId,
      Value<String> title,
      Value<String> subtitle,
      Value<String> category,
      Value<String> route,
      Value<DateTime> createdAt,
    });

class $$SavedBookmarksTableFilterComposer
    extends Composer<_$AppDatabase, $SavedBookmarksTable> {
  $$SavedBookmarksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtitle => $composableBuilder(
    column: $table.subtitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedBookmarksTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedBookmarksTable> {
  $$SavedBookmarksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtitle => $composableBuilder(
    column: $table.subtitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedBookmarksTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedBookmarksTable> {
  $$SavedBookmarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get subtitle =>
      $composableBuilder(column: $table.subtitle, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SavedBookmarksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedBookmarksTable,
          SavedBookmark,
          $$SavedBookmarksTableFilterComposer,
          $$SavedBookmarksTableOrderingComposer,
          $$SavedBookmarksTableAnnotationComposer,
          $$SavedBookmarksTableCreateCompanionBuilder,
          $$SavedBookmarksTableUpdateCompanionBuilder,
          (
            SavedBookmark,
            BaseReferences<_$AppDatabase, $SavedBookmarksTable, SavedBookmark>,
          ),
          SavedBookmark,
          PrefetchHooks Function()
        > {
  $$SavedBookmarksTableTableManager(
    _$AppDatabase db,
    $SavedBookmarksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedBookmarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedBookmarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedBookmarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> subtitle = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> route = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SavedBookmarksCompanion(
                id: id,
                itemId: itemId,
                title: title,
                subtitle: subtitle,
                category: category,
                route: route,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String itemId,
                required String title,
                Value<String> subtitle = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> route = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SavedBookmarksCompanion.insert(
                id: id,
                itemId: itemId,
                title: title,
                subtitle: subtitle,
                category: category,
                route: route,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavedBookmarksTable, SavedBookmark>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SavedBookmarksTable,
                    SavedBookmark
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedBookmarksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedBookmarksTable,
      SavedBookmark,
      $$SavedBookmarksTableFilterComposer,
      $$SavedBookmarksTableOrderingComposer,
      $$SavedBookmarksTableAnnotationComposer,
      $$SavedBookmarksTableCreateCompanionBuilder,
      $$SavedBookmarksTableUpdateCompanionBuilder,
      (
        SavedBookmark,
        BaseReferences<_$AppDatabase, $SavedBookmarksTable, SavedBookmark>,
      ),
      SavedBookmark,
      PrefetchHooks Function()
    >;
typedef $$ManagedContentTableCreateCompanionBuilder =
    ManagedContentCompanion Function({
      Value<int> id,
      required String itemId,
      required String type,
      required String title,
      required String body,
      Value<String> category,
      required String updatedAt,
    });
typedef $$ManagedContentTableUpdateCompanionBuilder =
    ManagedContentCompanion Function({
      Value<int> id,
      Value<String> itemId,
      Value<String> type,
      Value<String> title,
      Value<String> body,
      Value<String> category,
      Value<String> updatedAt,
    });

class $$ManagedContentTableFilterComposer
    extends Composer<_$AppDatabase, $ManagedContentTable> {
  $$ManagedContentTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ManagedContentTableOrderingComposer
    extends Composer<_$AppDatabase, $ManagedContentTable> {
  $$ManagedContentTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ManagedContentTableAnnotationComposer
    extends Composer<_$AppDatabase, $ManagedContentTable> {
  $$ManagedContentTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ManagedContentTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ManagedContentTable,
          ManagedContentData,
          $$ManagedContentTableFilterComposer,
          $$ManagedContentTableOrderingComposer,
          $$ManagedContentTableAnnotationComposer,
          $$ManagedContentTableCreateCompanionBuilder,
          $$ManagedContentTableUpdateCompanionBuilder,
          (
            ManagedContentData,
            BaseReferences<
              _$AppDatabase,
              $ManagedContentTable,
              ManagedContentData
            >,
          ),
          ManagedContentData,
          PrefetchHooks Function()
        > {
  $$ManagedContentTableTableManager(
    _$AppDatabase db,
    $ManagedContentTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ManagedContentTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ManagedContentTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ManagedContentTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => ManagedContentCompanion(
                id: id,
                itemId: itemId,
                type: type,
                title: title,
                body: body,
                category: category,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String itemId,
                required String type,
                required String title,
                required String body,
                Value<String> category = const Value.absent(),
                required String updatedAt,
              }) => ManagedContentCompanion.insert(
                id: id,
                itemId: itemId,
                type: type,
                title: title,
                body: body,
                category: category,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ManagedContentTable, ManagedContentData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ManagedContentTable,
                    ManagedContentData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ManagedContentTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ManagedContentTable,
      ManagedContentData,
      $$ManagedContentTableFilterComposer,
      $$ManagedContentTableOrderingComposer,
      $$ManagedContentTableAnnotationComposer,
      $$ManagedContentTableCreateCompanionBuilder,
      $$ManagedContentTableUpdateCompanionBuilder,
      (
        ManagedContentData,
        BaseReferences<_$AppDatabase, $ManagedContentTable, ManagedContentData>,
      ),
      ManagedContentData,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsStoreTableCreateCompanionBuilder =
    AppSettingsStoreCompanion Function({
      required String settingKey,
      required String settingValue,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$AppSettingsStoreTableUpdateCompanionBuilder =
    AppSettingsStoreCompanion Function({
      Value<String> settingKey,
      Value<String> settingValue,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$AppSettingsStoreTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsStoreTable> {
  $$AppSettingsStoreTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsStoreTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsStoreTable> {
  $$AppSettingsStoreTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsStoreTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsStoreTable> {
  $$AppSettingsStoreTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get settingKey => $composableBuilder(
    column: $table.settingKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get settingValue => $composableBuilder(
    column: $table.settingValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppSettingsStoreTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsStoreTable,
          AppSettingsStoreData,
          $$AppSettingsStoreTableFilterComposer,
          $$AppSettingsStoreTableOrderingComposer,
          $$AppSettingsStoreTableAnnotationComposer,
          $$AppSettingsStoreTableCreateCompanionBuilder,
          $$AppSettingsStoreTableUpdateCompanionBuilder,
          (
            AppSettingsStoreData,
            BaseReferences<
              _$AppDatabase,
              $AppSettingsStoreTable,
              AppSettingsStoreData
            >,
          ),
          AppSettingsStoreData,
          PrefetchHooks Function()
        > {
  $$AppSettingsStoreTableTableManager(
    _$AppDatabase db,
    $AppSettingsStoreTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsStoreTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsStoreTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsStoreTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> settingKey = const Value.absent(),
                Value<String> settingValue = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsStoreCompanion(
                settingKey: settingKey,
                settingValue: settingValue,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String settingKey,
                required String settingValue,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsStoreCompanion.insert(
                settingKey: settingKey,
                settingValue: settingValue,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsStoreTable, AppSettingsStoreData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $AppSettingsStoreTable,
                    AppSettingsStoreData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsStoreTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsStoreTable,
      AppSettingsStoreData,
      $$AppSettingsStoreTableFilterComposer,
      $$AppSettingsStoreTableOrderingComposer,
      $$AppSettingsStoreTableAnnotationComposer,
      $$AppSettingsStoreTableCreateCompanionBuilder,
      $$AppSettingsStoreTableUpdateCompanionBuilder,
      (
        AppSettingsStoreData,
        BaseReferences<
          _$AppDatabase,
          $AppSettingsStoreTable,
          AppSettingsStoreData
        >,
      ),
      AppSettingsStoreData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AppNotesTableTableManager get appNotes =>
      $$AppNotesTableTableManager(_db, _db.appNotes);
  $$AppUsersTableTableManager get appUsers =>
      $$AppUsersTableTableManager(_db, _db.appUsers);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$SavedBookmarksTableTableManager get savedBookmarks =>
      $$SavedBookmarksTableTableManager(_db, _db.savedBookmarks);
  $$ManagedContentTableTableManager get managedContent =>
      $$ManagedContentTableTableManager(_db, _db.managedContent);
  $$AppSettingsStoreTableTableManager get appSettingsStore =>
      $$AppSettingsStoreTableTableManager(_db, _db.appSettingsStore);
}
