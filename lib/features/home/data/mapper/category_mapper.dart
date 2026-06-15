import 'package:ecommerce/features/home/data/models/category_model.dart';
import 'package:ecommerce/features/home/domian/entities/category.dart';

extension CategoryMapper on CategoryModel {
  Category toEntity() => Category(id, image, name, slug);
}
