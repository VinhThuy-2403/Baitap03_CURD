package vn.iotstar.service;

import vn.iotstar.Dao.UserDao;
import vn.iotstar.Dao.UserDaoImpl;
import vn.iotstar.model.User;

public class UserServiceImpl implements UserService {
	UserDao userDao = new UserDaoImpl();

	@Override
	public User login(String username, String password) {

		User user = this.get(username);
		if (user != null && password.equals(user.getPassWord())) {
			return user;
		}

		return null;
	}

	@Override
	public User get(String username) {
		return userDao.get(username);
	}

	@Override
	public boolean register(String username, String password, String email, String fullname, String phone) {
		if (userDao.checkExistUsername(username)) {
			return false;
		}

		java.sql.Date date = new java.sql.Date(System.currentTimeMillis());

		try {
			User u = new User(email, username, password, fullname, phone, 5, date);
			userDao.insert(u);
			return true;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	public boolean checkExistEmail(String email) {
		return userDao.checkExistEmail(email);
	}

	public boolean checkExistUsername(String username) {
		return userDao.checkExistUsername(username);
	}

	@Override
	public boolean checkExistPhone(String phone) {
		return userDao.checkExistPhone(phone);
	}

	@Override
	public void insert(User user) {
		userDao.insert(user);
	}

	@Override
	public boolean resetPasswordByEmail(String email, String newPassword) {
		User u = userDao.getByEmail(email);
		if (u == null)
			return false;
		return userDao.updatePasswordByEmail(email, newPassword);
	}

}
