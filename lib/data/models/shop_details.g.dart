// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_details.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetShopDetailCollection on Isar {
  IsarCollection<ShopDetail> get shopDetails => this.collection();
}

const ShopDetailSchema = CollectionSchema(
  name: r'ShopDetail',
  id: -4218662289211575175,
  properties: {
    r'createdAt': PropertySchema(
      id: 0,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'shopAddress': PropertySchema(
      id: 1,
      name: r'shopAddress',
      type: IsarType.string,
    ),
    r'shopId': PropertySchema(
      id: 2,
      name: r'shopId',
      type: IsarType.string,
    ),
    r'shopName': PropertySchema(
      id: 3,
      name: r'shopName',
      type: IsarType.string,
    ),
    r'shopType': PropertySchema(
      id: 4,
      name: r'shopType',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 5,
      name: r'updatedAt',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _shopDetailEstimateSize,
  serialize: _shopDetailSerialize,
  deserialize: _shopDetailDeserialize,
  deserializeProp: _shopDetailDeserializeProp,
  idName: r'id',
  indexes: {
    r'shopId': IndexSchema(
      id: 4502922094527709227,
      name: r'shopId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'shopId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'shopName': IndexSchema(
      id: 6444792735629480197,
      name: r'shopName',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'shopName',
          type: IndexType.hash,
          caseSensitive: false,
        )
      ],
    ),
    r'shopAddress': IndexSchema(
      id: 9158547548131515141,
      name: r'shopAddress',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'shopAddress',
          type: IndexType.hash,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _shopDetailGetId,
  getLinks: _shopDetailGetLinks,
  attach: _shopDetailAttach,
  version: '3.1.0+1',
);

int _shopDetailEstimateSize(
  ShopDetail object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.shopAddress.length * 3;
  bytesCount += 3 + object.shopId.length * 3;
  bytesCount += 3 + object.shopName.length * 3;
  bytesCount += 3 + object.shopType.length * 3;
  return bytesCount;
}

void _shopDetailSerialize(
  ShopDetail object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.createdAt);
  writer.writeString(offsets[1], object.shopAddress);
  writer.writeString(offsets[2], object.shopId);
  writer.writeString(offsets[3], object.shopName);
  writer.writeString(offsets[4], object.shopType);
  writer.writeDateTime(offsets[5], object.updatedAt);
}

ShopDetail _shopDetailDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ShopDetail(
    createdAt: reader.readDateTime(offsets[0]),
    shopAddress: reader.readString(offsets[1]),
    shopId: reader.readString(offsets[2]),
    shopName: reader.readString(offsets[3]),
    shopType: reader.readString(offsets[4]),
    updatedAt: reader.readDateTimeOrNull(offsets[5]),
  );
  object.id = id;
  return object;
}

P _shopDetailDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readDateTimeOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _shopDetailGetId(ShopDetail object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _shopDetailGetLinks(ShopDetail object) {
  return [];
}

void _shopDetailAttach(IsarCollection<dynamic> col, Id id, ShopDetail object) {
  object.id = id;
}

extension ShopDetailByIndex on IsarCollection<ShopDetail> {
  Future<ShopDetail?> getByShopName(String shopName) {
    return getByIndex(r'shopName', [shopName]);
  }

  ShopDetail? getByShopNameSync(String shopName) {
    return getByIndexSync(r'shopName', [shopName]);
  }

  Future<bool> deleteByShopName(String shopName) {
    return deleteByIndex(r'shopName', [shopName]);
  }

  bool deleteByShopNameSync(String shopName) {
    return deleteByIndexSync(r'shopName', [shopName]);
  }

  Future<List<ShopDetail?>> getAllByShopName(List<String> shopNameValues) {
    final values = shopNameValues.map((e) => [e]).toList();
    return getAllByIndex(r'shopName', values);
  }

  List<ShopDetail?> getAllByShopNameSync(List<String> shopNameValues) {
    final values = shopNameValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'shopName', values);
  }

  Future<int> deleteAllByShopName(List<String> shopNameValues) {
    final values = shopNameValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'shopName', values);
  }

  int deleteAllByShopNameSync(List<String> shopNameValues) {
    final values = shopNameValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'shopName', values);
  }

  Future<Id> putByShopName(ShopDetail object) {
    return putByIndex(r'shopName', object);
  }

  Id putByShopNameSync(ShopDetail object, {bool saveLinks = true}) {
    return putByIndexSync(r'shopName', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByShopName(List<ShopDetail> objects) {
    return putAllByIndex(r'shopName', objects);
  }

  List<Id> putAllByShopNameSync(List<ShopDetail> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'shopName', objects, saveLinks: saveLinks);
  }

  Future<ShopDetail?> getByShopAddress(String shopAddress) {
    return getByIndex(r'shopAddress', [shopAddress]);
  }

  ShopDetail? getByShopAddressSync(String shopAddress) {
    return getByIndexSync(r'shopAddress', [shopAddress]);
  }

  Future<bool> deleteByShopAddress(String shopAddress) {
    return deleteByIndex(r'shopAddress', [shopAddress]);
  }

  bool deleteByShopAddressSync(String shopAddress) {
    return deleteByIndexSync(r'shopAddress', [shopAddress]);
  }

  Future<List<ShopDetail?>> getAllByShopAddress(
      List<String> shopAddressValues) {
    final values = shopAddressValues.map((e) => [e]).toList();
    return getAllByIndex(r'shopAddress', values);
  }

  List<ShopDetail?> getAllByShopAddressSync(List<String> shopAddressValues) {
    final values = shopAddressValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'shopAddress', values);
  }

  Future<int> deleteAllByShopAddress(List<String> shopAddressValues) {
    final values = shopAddressValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'shopAddress', values);
  }

  int deleteAllByShopAddressSync(List<String> shopAddressValues) {
    final values = shopAddressValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'shopAddress', values);
  }

  Future<Id> putByShopAddress(ShopDetail object) {
    return putByIndex(r'shopAddress', object);
  }

  Id putByShopAddressSync(ShopDetail object, {bool saveLinks = true}) {
    return putByIndexSync(r'shopAddress', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByShopAddress(List<ShopDetail> objects) {
    return putAllByIndex(r'shopAddress', objects);
  }

  List<Id> putAllByShopAddressSync(List<ShopDetail> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'shopAddress', objects, saveLinks: saveLinks);
  }
}

extension ShopDetailQueryWhereSort
    on QueryBuilder<ShopDetail, ShopDetail, QWhere> {
  QueryBuilder<ShopDetail, ShopDetail, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ShopDetailQueryWhere
    on QueryBuilder<ShopDetail, ShopDetail, QWhereClause> {
  QueryBuilder<ShopDetail, ShopDetail, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterWhereClause> shopIdEqualTo(
      String shopId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'shopId',
        value: [shopId],
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterWhereClause> shopIdNotEqualTo(
      String shopId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'shopId',
              lower: [],
              upper: [shopId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'shopId',
              lower: [shopId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'shopId',
              lower: [shopId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'shopId',
              lower: [],
              upper: [shopId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterWhereClause> shopNameEqualTo(
      String shopName) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'shopName',
        value: [shopName],
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterWhereClause> shopNameNotEqualTo(
      String shopName) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'shopName',
              lower: [],
              upper: [shopName],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'shopName',
              lower: [shopName],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'shopName',
              lower: [shopName],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'shopName',
              lower: [],
              upper: [shopName],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterWhereClause> shopAddressEqualTo(
      String shopAddress) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'shopAddress',
        value: [shopAddress],
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterWhereClause> shopAddressNotEqualTo(
      String shopAddress) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'shopAddress',
              lower: [],
              upper: [shopAddress],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'shopAddress',
              lower: [shopAddress],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'shopAddress',
              lower: [shopAddress],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'shopAddress',
              lower: [],
              upper: [shopAddress],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ShopDetailQueryFilter
    on QueryBuilder<ShopDetail, ShopDetail, QFilterCondition> {
  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> createdAtEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopAddressEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shopAddress',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopAddressGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'shopAddress',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopAddressLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'shopAddress',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopAddressBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'shopAddress',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopAddressStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'shopAddress',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopAddressEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'shopAddress',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopAddressContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'shopAddress',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopAddressMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'shopAddress',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopAddressIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shopAddress',
        value: '',
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopAddressIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'shopAddress',
        value: '',
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shopId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'shopId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'shopId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'shopId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'shopId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'shopId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopIdContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'shopId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopIdMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'shopId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shopId',
        value: '',
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'shopId',
        value: '',
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shopName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'shopName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'shopName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'shopName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'shopName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'shopName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopNameContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'shopName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopNameMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'shopName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shopName',
        value: '',
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'shopName',
        value: '',
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopTypeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shopType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopTypeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'shopType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopTypeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'shopType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopTypeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'shopType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopTypeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'shopType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopTypeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'shopType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopTypeContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'shopType',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> shopTypeMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'shopType',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopTypeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shopType',
        value: '',
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      shopTypeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'shopType',
        value: '',
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      updatedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'updatedAt',
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      updatedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'updatedAt',
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> updatedAtEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition>
      updatedAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> updatedAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterFilterCondition> updatedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'updatedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ShopDetailQueryObject
    on QueryBuilder<ShopDetail, ShopDetail, QFilterCondition> {}

extension ShopDetailQueryLinks
    on QueryBuilder<ShopDetail, ShopDetail, QFilterCondition> {}

extension ShopDetailQuerySortBy
    on QueryBuilder<ShopDetail, ShopDetail, QSortBy> {
  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> sortByShopAddress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopAddress', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> sortByShopAddressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopAddress', Sort.desc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> sortByShopId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopId', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> sortByShopIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopId', Sort.desc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> sortByShopName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopName', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> sortByShopNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopName', Sort.desc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> sortByShopType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopType', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> sortByShopTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopType', Sort.desc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension ShopDetailQuerySortThenBy
    on QueryBuilder<ShopDetail, ShopDetail, QSortThenBy> {
  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByShopAddress() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopAddress', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByShopAddressDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopAddress', Sort.desc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByShopId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopId', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByShopIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopId', Sort.desc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByShopName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopName', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByShopNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopName', Sort.desc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByShopType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopType', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByShopTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shopType', Sort.desc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }
}

extension ShopDetailQueryWhereDistinct
    on QueryBuilder<ShopDetail, ShopDetail, QDistinct> {
  QueryBuilder<ShopDetail, ShopDetail, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QDistinct> distinctByShopAddress(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'shopAddress', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QDistinct> distinctByShopId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'shopId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QDistinct> distinctByShopName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'shopName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QDistinct> distinctByShopType(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'shopType', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ShopDetail, ShopDetail, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }
}

extension ShopDetailQueryProperty
    on QueryBuilder<ShopDetail, ShopDetail, QQueryProperty> {
  QueryBuilder<ShopDetail, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ShopDetail, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<ShopDetail, String, QQueryOperations> shopAddressProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'shopAddress');
    });
  }

  QueryBuilder<ShopDetail, String, QQueryOperations> shopIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'shopId');
    });
  }

  QueryBuilder<ShopDetail, String, QQueryOperations> shopNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'shopName');
    });
  }

  QueryBuilder<ShopDetail, String, QQueryOperations> shopTypeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'shopType');
    });
  }

  QueryBuilder<ShopDetail, DateTime?, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }
}
