// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car_db.dart';

// ignore_for_file: type=lint
class $DbFavoriteCarTable extends DbFavoriteCar
    with TableInfo<$DbFavoriteCarTable, DbFavoriteCarData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DbFavoriteCarTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _carIdMeta = const VerificationMeta('carId');
  @override
  late final GeneratedColumn<int> carId = GeneratedColumn<int>(
    'car_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, carId, name, price];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'db_favorite_car';
  @override
  VerificationContext validateIntegrity(
    Insertable<DbFavoriteCarData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('car_id')) {
      context.handle(
        _carIdMeta,
        carId.isAcceptableOrUnknown(data['car_id']!, _carIdMeta),
      );
    } else if (isInserting) {
      context.missing(_carIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DbFavoriteCarData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DbFavoriteCarData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      carId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}car_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price'],
      )!,
    );
  }

  @override
  $DbFavoriteCarTable createAlias(String alias) {
    return $DbFavoriteCarTable(attachedDatabase, alias);
  }
}

class DbFavoriteCarData extends DataClass
    implements Insertable<DbFavoriteCarData> {
  final int id;
  final int carId;
  final String name;
  final double price;
  const DbFavoriteCarData({
    required this.id,
    required this.carId,
    required this.name,
    required this.price,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['car_id'] = Variable<int>(carId);
    map['name'] = Variable<String>(name);
    map['price'] = Variable<double>(price);
    return map;
  }

  DbFavoriteCarCompanion toCompanion(bool nullToAbsent) {
    return DbFavoriteCarCompanion(
      id: Value(id),
      carId: Value(carId),
      name: Value(name),
      price: Value(price),
    );
  }

  factory DbFavoriteCarData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DbFavoriteCarData(
      id: serializer.fromJson<int>(json['id']),
      carId: serializer.fromJson<int>(json['carId']),
      name: serializer.fromJson<String>(json['name']),
      price: serializer.fromJson<double>(json['price']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'carId': serializer.toJson<int>(carId),
      'name': serializer.toJson<String>(name),
      'price': serializer.toJson<double>(price),
    };
  }

  DbFavoriteCarData copyWith({
    int? id,
    int? carId,
    String? name,
    double? price,
  }) => DbFavoriteCarData(
    id: id ?? this.id,
    carId: carId ?? this.carId,
    name: name ?? this.name,
    price: price ?? this.price,
  );
  DbFavoriteCarData copyWithCompanion(DbFavoriteCarCompanion data) {
    return DbFavoriteCarData(
      id: data.id.present ? data.id.value : this.id,
      carId: data.carId.present ? data.carId.value : this.carId,
      name: data.name.present ? data.name.value : this.name,
      price: data.price.present ? data.price.value : this.price,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DbFavoriteCarData(')
          ..write('id: $id, ')
          ..write('carId: $carId, ')
          ..write('name: $name, ')
          ..write('price: $price')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, carId, name, price);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DbFavoriteCarData &&
          other.id == this.id &&
          other.carId == this.carId &&
          other.name == this.name &&
          other.price == this.price);
}

class DbFavoriteCarCompanion extends UpdateCompanion<DbFavoriteCarData> {
  final Value<int> id;
  final Value<int> carId;
  final Value<String> name;
  final Value<double> price;
  const DbFavoriteCarCompanion({
    this.id = const Value.absent(),
    this.carId = const Value.absent(),
    this.name = const Value.absent(),
    this.price = const Value.absent(),
  });
  DbFavoriteCarCompanion.insert({
    this.id = const Value.absent(),
    required int carId,
    required String name,
    required double price,
  }) : carId = Value(carId),
       name = Value(name),
       price = Value(price);
  static Insertable<DbFavoriteCarData> custom({
    Expression<int>? id,
    Expression<int>? carId,
    Expression<String>? name,
    Expression<double>? price,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (carId != null) 'car_id': carId,
      if (name != null) 'name': name,
      if (price != null) 'price': price,
    });
  }

  DbFavoriteCarCompanion copyWith({
    Value<int>? id,
    Value<int>? carId,
    Value<String>? name,
    Value<double>? price,
  }) {
    return DbFavoriteCarCompanion(
      id: id ?? this.id,
      carId: carId ?? this.carId,
      name: name ?? this.name,
      price: price ?? this.price,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (carId.present) {
      map['car_id'] = Variable<int>(carId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DbFavoriteCarCompanion(')
          ..write('id: $id, ')
          ..write('carId: $carId, ')
          ..write('name: $name, ')
          ..write('price: $price')
          ..write(')'))
        .toString();
  }
}

class $DbRecentCarTable extends DbRecentCar
    with TableInfo<$DbRecentCarTable, DbRecentCarData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DbRecentCarTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _carIdMeta = const VerificationMeta('carId');
  @override
  late final GeneratedColumn<int> carId = GeneratedColumn<int>(
    'car_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _viewedAtMeta = const VerificationMeta(
    'viewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> viewedAt = GeneratedColumn<DateTime>(
    'viewed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, carId, name, viewedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'db_recent_car';
  @override
  VerificationContext validateIntegrity(
    Insertable<DbRecentCarData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('car_id')) {
      context.handle(
        _carIdMeta,
        carId.isAcceptableOrUnknown(data['car_id']!, _carIdMeta),
      );
    } else if (isInserting) {
      context.missing(_carIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('viewed_at')) {
      context.handle(
        _viewedAtMeta,
        viewedAt.isAcceptableOrUnknown(data['viewed_at']!, _viewedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_viewedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DbRecentCarData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DbRecentCarData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      carId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}car_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      viewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}viewed_at'],
      )!,
    );
  }

  @override
  $DbRecentCarTable createAlias(String alias) {
    return $DbRecentCarTable(attachedDatabase, alias);
  }
}

class DbRecentCarData extends DataClass implements Insertable<DbRecentCarData> {
  final int id;
  final int carId;
  final String name;
  final DateTime viewedAt;
  const DbRecentCarData({
    required this.id,
    required this.carId,
    required this.name,
    required this.viewedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['car_id'] = Variable<int>(carId);
    map['name'] = Variable<String>(name);
    map['viewed_at'] = Variable<DateTime>(viewedAt);
    return map;
  }

  DbRecentCarCompanion toCompanion(bool nullToAbsent) {
    return DbRecentCarCompanion(
      id: Value(id),
      carId: Value(carId),
      name: Value(name),
      viewedAt: Value(viewedAt),
    );
  }

  factory DbRecentCarData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DbRecentCarData(
      id: serializer.fromJson<int>(json['id']),
      carId: serializer.fromJson<int>(json['carId']),
      name: serializer.fromJson<String>(json['name']),
      viewedAt: serializer.fromJson<DateTime>(json['viewedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'carId': serializer.toJson<int>(carId),
      'name': serializer.toJson<String>(name),
      'viewedAt': serializer.toJson<DateTime>(viewedAt),
    };
  }

  DbRecentCarData copyWith({
    int? id,
    int? carId,
    String? name,
    DateTime? viewedAt,
  }) => DbRecentCarData(
    id: id ?? this.id,
    carId: carId ?? this.carId,
    name: name ?? this.name,
    viewedAt: viewedAt ?? this.viewedAt,
  );
  DbRecentCarData copyWithCompanion(DbRecentCarCompanion data) {
    return DbRecentCarData(
      id: data.id.present ? data.id.value : this.id,
      carId: data.carId.present ? data.carId.value : this.carId,
      name: data.name.present ? data.name.value : this.name,
      viewedAt: data.viewedAt.present ? data.viewedAt.value : this.viewedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DbRecentCarData(')
          ..write('id: $id, ')
          ..write('carId: $carId, ')
          ..write('name: $name, ')
          ..write('viewedAt: $viewedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, carId, name, viewedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DbRecentCarData &&
          other.id == this.id &&
          other.carId == this.carId &&
          other.name == this.name &&
          other.viewedAt == this.viewedAt);
}

class DbRecentCarCompanion extends UpdateCompanion<DbRecentCarData> {
  final Value<int> id;
  final Value<int> carId;
  final Value<String> name;
  final Value<DateTime> viewedAt;
  const DbRecentCarCompanion({
    this.id = const Value.absent(),
    this.carId = const Value.absent(),
    this.name = const Value.absent(),
    this.viewedAt = const Value.absent(),
  });
  DbRecentCarCompanion.insert({
    this.id = const Value.absent(),
    required int carId,
    required String name,
    required DateTime viewedAt,
  }) : carId = Value(carId),
       name = Value(name),
       viewedAt = Value(viewedAt);
  static Insertable<DbRecentCarData> custom({
    Expression<int>? id,
    Expression<int>? carId,
    Expression<String>? name,
    Expression<DateTime>? viewedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (carId != null) 'car_id': carId,
      if (name != null) 'name': name,
      if (viewedAt != null) 'viewed_at': viewedAt,
    });
  }

  DbRecentCarCompanion copyWith({
    Value<int>? id,
    Value<int>? carId,
    Value<String>? name,
    Value<DateTime>? viewedAt,
  }) {
    return DbRecentCarCompanion(
      id: id ?? this.id,
      carId: carId ?? this.carId,
      name: name ?? this.name,
      viewedAt: viewedAt ?? this.viewedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (carId.present) {
      map['car_id'] = Variable<int>(carId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (viewedAt.present) {
      map['viewed_at'] = Variable<DateTime>(viewedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DbRecentCarCompanion(')
          ..write('id: $id, ')
          ..write('carId: $carId, ')
          ..write('name: $name, ')
          ..write('viewedAt: $viewedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$CarDatabase extends GeneratedDatabase {
  _$CarDatabase(QueryExecutor e) : super(e);
  $CarDatabaseManager get managers => $CarDatabaseManager(this);
  late final $DbFavoriteCarTable dbFavoriteCar = $DbFavoriteCarTable(this);
  late final $DbRecentCarTable dbRecentCar = $DbRecentCarTable(this);
  late final FavoriteCarDao favoriteCarDao = FavoriteCarDao(
    this as CarDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    dbFavoriteCar,
    dbRecentCar,
  ];
}

typedef $$DbFavoriteCarTableCreateCompanionBuilder =
    DbFavoriteCarCompanion Function({
      Value<int> id,
      required int carId,
      required String name,
      required double price,
    });
typedef $$DbFavoriteCarTableUpdateCompanionBuilder =
    DbFavoriteCarCompanion Function({
      Value<int> id,
      Value<int> carId,
      Value<String> name,
      Value<double> price,
    });

class $$DbFavoriteCarTableFilterComposer
    extends Composer<_$CarDatabase, $DbFavoriteCarTable> {
  $$DbFavoriteCarTableFilterComposer({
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

  ColumnFilters<int> get carId => $composableBuilder(
    column: $table.carId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DbFavoriteCarTableOrderingComposer
    extends Composer<_$CarDatabase, $DbFavoriteCarTable> {
  $$DbFavoriteCarTableOrderingComposer({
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

  ColumnOrderings<int> get carId => $composableBuilder(
    column: $table.carId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DbFavoriteCarTableAnnotationComposer
    extends Composer<_$CarDatabase, $DbFavoriteCarTable> {
  $$DbFavoriteCarTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get carId =>
      $composableBuilder(column: $table.carId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);
}

class $$DbFavoriteCarTableTableManager
    extends
        RootTableManager<
          _$CarDatabase,
          $DbFavoriteCarTable,
          DbFavoriteCarData,
          $$DbFavoriteCarTableFilterComposer,
          $$DbFavoriteCarTableOrderingComposer,
          $$DbFavoriteCarTableAnnotationComposer,
          $$DbFavoriteCarTableCreateCompanionBuilder,
          $$DbFavoriteCarTableUpdateCompanionBuilder,
          (
            DbFavoriteCarData,
            BaseReferences<
              _$CarDatabase,
              $DbFavoriteCarTable,
              DbFavoriteCarData
            >,
          ),
          DbFavoriteCarData,
          PrefetchHooks Function()
        > {
  $$DbFavoriteCarTableTableManager(_$CarDatabase db, $DbFavoriteCarTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DbFavoriteCarTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DbFavoriteCarTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DbFavoriteCarTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> carId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> price = const Value.absent(),
              }) => DbFavoriteCarCompanion(
                id: id,
                carId: carId,
                name: name,
                price: price,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int carId,
                required String name,
                required double price,
              }) => DbFavoriteCarCompanion.insert(
                id: id,
                carId: carId,
                name: name,
                price: price,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DbFavoriteCarTableProcessedTableManager =
    ProcessedTableManager<
      _$CarDatabase,
      $DbFavoriteCarTable,
      DbFavoriteCarData,
      $$DbFavoriteCarTableFilterComposer,
      $$DbFavoriteCarTableOrderingComposer,
      $$DbFavoriteCarTableAnnotationComposer,
      $$DbFavoriteCarTableCreateCompanionBuilder,
      $$DbFavoriteCarTableUpdateCompanionBuilder,
      (
        DbFavoriteCarData,
        BaseReferences<_$CarDatabase, $DbFavoriteCarTable, DbFavoriteCarData>,
      ),
      DbFavoriteCarData,
      PrefetchHooks Function()
    >;
typedef $$DbRecentCarTableCreateCompanionBuilder =
    DbRecentCarCompanion Function({
      Value<int> id,
      required int carId,
      required String name,
      required DateTime viewedAt,
    });
typedef $$DbRecentCarTableUpdateCompanionBuilder =
    DbRecentCarCompanion Function({
      Value<int> id,
      Value<int> carId,
      Value<String> name,
      Value<DateTime> viewedAt,
    });

class $$DbRecentCarTableFilterComposer
    extends Composer<_$CarDatabase, $DbRecentCarTable> {
  $$DbRecentCarTableFilterComposer({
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

  ColumnFilters<int> get carId => $composableBuilder(
    column: $table.carId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get viewedAt => $composableBuilder(
    column: $table.viewedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DbRecentCarTableOrderingComposer
    extends Composer<_$CarDatabase, $DbRecentCarTable> {
  $$DbRecentCarTableOrderingComposer({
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

  ColumnOrderings<int> get carId => $composableBuilder(
    column: $table.carId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get viewedAt => $composableBuilder(
    column: $table.viewedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DbRecentCarTableAnnotationComposer
    extends Composer<_$CarDatabase, $DbRecentCarTable> {
  $$DbRecentCarTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get carId =>
      $composableBuilder(column: $table.carId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get viewedAt =>
      $composableBuilder(column: $table.viewedAt, builder: (column) => column);
}

class $$DbRecentCarTableTableManager
    extends
        RootTableManager<
          _$CarDatabase,
          $DbRecentCarTable,
          DbRecentCarData,
          $$DbRecentCarTableFilterComposer,
          $$DbRecentCarTableOrderingComposer,
          $$DbRecentCarTableAnnotationComposer,
          $$DbRecentCarTableCreateCompanionBuilder,
          $$DbRecentCarTableUpdateCompanionBuilder,
          (
            DbRecentCarData,
            BaseReferences<_$CarDatabase, $DbRecentCarTable, DbRecentCarData>,
          ),
          DbRecentCarData,
          PrefetchHooks Function()
        > {
  $$DbRecentCarTableTableManager(_$CarDatabase db, $DbRecentCarTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DbRecentCarTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DbRecentCarTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DbRecentCarTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> carId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> viewedAt = const Value.absent(),
              }) => DbRecentCarCompanion(
                id: id,
                carId: carId,
                name: name,
                viewedAt: viewedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int carId,
                required String name,
                required DateTime viewedAt,
              }) => DbRecentCarCompanion.insert(
                id: id,
                carId: carId,
                name: name,
                viewedAt: viewedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DbRecentCarTableProcessedTableManager =
    ProcessedTableManager<
      _$CarDatabase,
      $DbRecentCarTable,
      DbRecentCarData,
      $$DbRecentCarTableFilterComposer,
      $$DbRecentCarTableOrderingComposer,
      $$DbRecentCarTableAnnotationComposer,
      $$DbRecentCarTableCreateCompanionBuilder,
      $$DbRecentCarTableUpdateCompanionBuilder,
      (
        DbRecentCarData,
        BaseReferences<_$CarDatabase, $DbRecentCarTable, DbRecentCarData>,
      ),
      DbRecentCarData,
      PrefetchHooks Function()
    >;

class $CarDatabaseManager {
  final _$CarDatabase _db;
  $CarDatabaseManager(this._db);
  $$DbFavoriteCarTableTableManager get dbFavoriteCar =>
      $$DbFavoriteCarTableTableManager(_db, _db.dbFavoriteCar);
  $$DbRecentCarTableTableManager get dbRecentCar =>
      $$DbRecentCarTableTableManager(_db, _db.dbRecentCar);
}

mixin _$FavoriteCarDaoMixin on DatabaseAccessor<CarDatabase> {
  $DbFavoriteCarTable get dbFavoriteCar => attachedDatabase.dbFavoriteCar;
  FavoriteCarDaoManager get managers => FavoriteCarDaoManager(this);
}

class FavoriteCarDaoManager {
  final _$FavoriteCarDaoMixin _db;
  FavoriteCarDaoManager(this._db);
  $$DbFavoriteCarTableTableManager get dbFavoriteCar =>
      $$DbFavoriteCarTableTableManager(_db.attachedDatabase, _db.dbFavoriteCar);
}
