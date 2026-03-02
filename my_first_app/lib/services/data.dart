import 'package:my_first_app/model/categorymodel.dart';

List<CategoryModel> getCategory() {
  List<CategoryModel> Category = [];

  CategoryModel categoryModel = new CategoryModel();

  categoryModel.CategoryName = "Business";
  categoryModel.CategoryImage = "images/business.png";
  Category.add(categoryModel);
  categoryModel = new CategoryModel();

  categoryModel.CategoryName = "Entertainment";
  categoryModel.CategoryImage = "images/entertainment.png";
  Category.add(categoryModel);
  categoryModel = new CategoryModel();

  categoryModel.CategoryName = "Sports";
  categoryModel.CategoryImage = "images/Sports.png";
  Category.add(categoryModel);
  categoryModel = new CategoryModel();

  categoryModel.CategoryName = "Technology";
  categoryModel.CategoryImage = "images/techno.png";
  Category.add(categoryModel);
  categoryModel = new CategoryModel();

  return Category;
}
