package vn.iotstar.service;

import java.io.File;
import java.util.List;

import vn.iotstar.Dao.CategoryDAOImpl;
import vn.iotstar.Dao.CategoryDao;
import vn.iotstar.model.Category;

public class CategoryServiceImpl implements CategoryService {
	CategoryDao categoryDao = new CategoryDAOImpl();

	@Override
	public void insert(Category category) {
		// TODO Auto-generated method stub
		categoryDao.insert(category);

	}

	@Override
	public void edit(Category newCategory) {
		// TODO Auto-generated method stub
		Category oldCategory = categoryDao.get(newCategory.getCateid());
		oldCategory.setCatename(newCategory.getCatename());
		if (newCategory.getIcon() != null) {
			// XOA ANH CU DI
			String fileName = oldCategory.getIcon();
			final String dir = "D:\\Nam 3\\LT Web\\Baitap03";
			File file = new File(dir + "/category" + fileName);
			if (file.exists()) {
				file.delete();
			}
			oldCategory.setIcon(newCategory.getIcon());
		}
		categoryDao.edit(oldCategory);
	}

	@Override
	public void delete(int id) {
		// TODO Auto-generated method stub
		categoryDao.delete(id);
	}

	@Override
	public Category get(int id) {
		// TODO Auto-generated method stub
		return categoryDao.get(id);
	}

	@Override
	public Category get(String name) {
		// TODO Auto-generated method stub
		return categoryDao.get(name);
	}

	@Override
	public List<Category> getAll() {
		// TODO Auto-generated method stub
		return categoryDao.getAll();
	}

	@Override
	public List<Category> search(String catename) {
		// TODO Auto-generated method stub
		return categoryDao.search(catename);
	}

}
