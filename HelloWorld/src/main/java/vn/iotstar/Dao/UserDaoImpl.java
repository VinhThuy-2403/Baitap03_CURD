package vn.iotstar.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import vn.iotstar.config.DBConnect;
import vn.iotstar.model.User;

public class UserDaoImpl implements UserDao {
	public Connection conn = null;
	public PreparedStatement ps = null;
	public ResultSet rs = null;

	@Override
	public User get(String username) {
		String sql = "SELECT id, email, userName, passWord, fullName, phone, roleid, createdDate "
				+ "FROM [User] WHERE RTRIM(userName) = ?";
		try (Connection conn = new DBConnect().getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, username == null ? null : username.trim());

			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					User user = new User();
					user.setId(rs.getInt("id"));
					user.setEmail(rs.getString("email"));
					user.setUserName(rs.getString("userName"));
					user.setPassWord(rs.getString("passWord"));
					user.setFullName(rs.getString("fullName"));
					user.setPhone(rs.getString("phone"));
					user.setRoleid(rs.getInt("roleid"));
					user.setCreatedDate(rs.getDate("createdDate"));

					return user;
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	@Override
	public void insert(User user) {
		String sql = "INSERT INTO [User](email, userName, fullName, passWord, roleid, phone, createdDate) "
				+ "VALUES (?, ?, ?, ?, ?, ?, ?)";
		try (Connection conn = new DBConnect().getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, user.getEmail());
			ps.setString(2, user.getUserName());
			ps.setString(3, user.getFullName());
			ps.setString(4, user.getPassWord());
			ps.setInt(5, user.getRoleid());
			ps.setString(6, user.getPhone());
			ps.setDate(7, user.getCreatedDate());

			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Override
	public boolean checkExistEmail(String email) {
		String query = "SELECT 1 FROM [User] WHERE email = ?";
		try (Connection conn = new DBConnect().getConnection(); PreparedStatement ps = conn.prepareStatement(query)) {

			ps.setString(1, email);
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}
		} catch (Exception ex) {
			ex.printStackTrace();
			return false;
		}
	}

	@Override
	public boolean checkExistUsername(String username) {
		String query = "SELECT 1 FROM [User] WHERE userName = ?";
		try (Connection conn = new DBConnect().getConnection(); PreparedStatement ps = conn.prepareStatement(query)) {

			ps.setString(1, username);
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}
		} catch (Exception ex) {
			ex.printStackTrace();
			return false;
		}
	}

	@Override
	public boolean checkExistPhone(String phone) {
		String query = "SELECT 1 FROM [User] WHERE phone = ?";
		try (Connection conn = new DBConnect().getConnection(); PreparedStatement ps = conn.prepareStatement(query)) {

			ps.setString(1, phone);
			try (ResultSet rs = ps.executeQuery()) {
				return rs.next();
			}
		} catch (Exception ex) {
			ex.printStackTrace();
			return false;
		}
	}
	
	@Override
	public User getByEmail(String email) {
	    String sql = "SELECT id, email, userName, passWord, fullName, phone, roleid, createdDate " +
	                 "FROM [User] WHERE email = ?";
	    try (Connection conn = new DBConnect().getConnection();
	         PreparedStatement ps = conn.prepareStatement(sql)) {

	        ps.setString(1, email);
	        try (ResultSet rs = ps.executeQuery()) {
	            if (rs.next()) {
	                User user = new User();
	                user.setId(rs.getInt("id"));
	                user.setEmail(rs.getString("email"));
	                user.setUserName(rs.getString("userName"));
	                user.setPassWord(rs.getString("passWord"));
	                user.setFullName(rs.getString("fullName"));
	                user.setPhone(rs.getString("phone"));
	                user.setRoleid(rs.getInt("roleid"));
	                user.setCreatedDate(rs.getDate("createdDate"));
	                return user;
	            }
	        }
	    } catch (Exception e) { e.printStackTrace(); }
	    return null;
	}

	@Override
	public boolean updatePasswordByEmail(String email, String newPassword) {
	    String sql = "UPDATE [User] SET passWord=? WHERE email=?";
	    try (Connection conn = new DBConnect().getConnection();
	         PreparedStatement ps = conn.prepareStatement(sql)) {

	        ps.setString(1, newPassword); 
	        ps.setString(2, email);
	        int rows = ps.executeUpdate();
	        return rows == 1;
	    } catch (Exception e) {
	        e.printStackTrace();
	        return false;
	    }
	}


}
