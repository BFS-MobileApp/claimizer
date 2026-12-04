class CategoriesResponse {
  List<CategoryDataBean>? data;

  CategoriesResponse({this.data});

  CategoriesResponse.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = (json['data'] as List<dynamic>)
          .map((dynamic e) => CategoryDataBean.fromJson(e as Map<String, dynamic>))
          .toList();
    }
  }
}

class CategoryDataBean {
  int id;
  String referenceId;
  String name;
  String icon;
  SubCategory? subCategory;

  /// Group this category belongs to (GET claims/category-groups), or null.
  int? categoryGroupId;

  CategoryDataBean({required this.id, required this.referenceId, required this.name, required this.icon, this.subCategory, this.categoryGroupId});

  CategoryDataBean.fromJson(Map<String, dynamic> json) :
        id = json['id'] as int,
        referenceId = json['reference_id'] as String,
        name = json['name'] as String,
        icon = json['icon'] as String,
        subCategory = json['child'] != null ? SubCategory.fromJson(json['child'] as Map<String, dynamic>) : null,
        categoryGroupId = json['category_group_id'] is int
            ? json['category_group_id'] as int
            : int.tryParse('${json['category_group_id'] ?? ''}');
}

/// GET claims/category-groups?property_unit_id=X
class CategoryGroupsResponse {
  List<CategoryGroup> data = [];

  CategoryGroupsResponse.fromJson(Map<String, dynamic> json) {
    final list = json['data'];
    if (list is List) {
      data = list.whereType<Map>().map((e) => CategoryGroup.fromJson(Map<String, dynamic>.from(e))).toList();
    }
  }
}

class CategoryGroup {
  final int id;
  final String name;
  final bool isDefault;

  CategoryGroup({required this.id, required this.name, required this.isDefault});

  CategoryGroup.fromJson(Map<String, dynamic> json)
      : id = json['id'] is int ? json['id'] as int : int.parse('${json['id']}'),
        name = (json['name'] ?? '').toString(),
        isDefault = json['is_default'] == true || json['is_default'] == 1;
}

class SubCategory {
  List<SubCategoryDataBean>? data;

  SubCategory({this.data});

  SubCategory.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = (json['data'] as List<dynamic>)
          .map((dynamic e) => SubCategoryDataBean.fromJson(e as Map<String, dynamic>))
          .toList();
    }
  }
}

class SubCategoryDataBean {
  int id;
  String referenceId;
  String name;
  String icon;

  SubCategoryDataBean({required this.id, required this.referenceId, required this.name, required this.icon});

  SubCategoryDataBean.fromJson(Map<String, dynamic> json) :
        id = json['id'] as int,
        referenceId = json['reference_id'] as String,
        name = json['name'] as String,
        icon = json['icon'] as String;
}
