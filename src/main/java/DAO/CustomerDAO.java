package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import Connection.DBConnection;
import Model.CustomerModel;
import Model.ServicemanModel;

public class CustomerDAO {
	public static void RegisterCustomer(CustomerModel c) {
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "insert into customers(image,name,age,gender,contact,address,email,password) values(?,?,?,?,?,?,?,?)";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, c.getImage());
			pst.setString(2, c.getName());
			pst.setInt(3, c.getAge());
			pst.setString(4, c.getGender());
			pst.setLong(5, c.getContact());
			pst.setString(6, c.getAddress());
			pst.setString(7, c.getEmail());
			pst.setString(8, c.getPassword());
			pst.executeUpdate();
			System.out.println("data inserted.");
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public static CustomerModel LoginCustomer(String email, String password) {
		CustomerModel c = null;
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "select * from customers where email=? and password=?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, email);
			pst.setString(2, password);
			ResultSet rs = pst.executeQuery();
			if (rs.next()) {
				c = new CustomerModel();
				c.setId(rs.getInt("id"));
				c.setImage(rs.getString("image"));
				c.setName(rs.getString("name"));
				c.setAge(rs.getInt("age"));
				c.setGender(rs.getString("gender"));
				c.setContact(rs.getLong("contact"));
				c.setAddress(rs.getString("address"));
				c.setEmail(rs.getString("email"));
				c.setPassword(rs.getString("password"));
			}
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		return c;
	}

	public static void UpdateCustomer(CustomerModel c) {
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "update customers set image=?,name=?,age=?,gender=?,contact=?,address=?,email=? where id=?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, c.getImage());
			pst.setString(2, c.getName());
			pst.setInt(3, c.getAge());
			pst.setString(4, c.getGender());
			pst.setLong(5, c.getContact());
			pst.setString(6, c.getAddress());
			pst.setString(7, c.getEmail());
			pst.setInt(8, c.getId());
			pst.executeUpdate();
			System.out.println("data inserted.");
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
	}

	public static boolean CheckOldPassword(String email, String op) {
		boolean flag = false;
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "select * from customers where email = ? and password = ?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, email);
			pst.setString(2, op);
			ResultSet rs = pst.executeQuery();
			if (rs.next()) {
				flag = true;
			}
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		return flag;
	}

	public static void changePassword(String email, String np) {
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "update customers set password = ? where email = ?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, np);
			pst.setString(2, email);
			pst.executeUpdate();
			System.out.println("Password Changed.");
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
	}
}
