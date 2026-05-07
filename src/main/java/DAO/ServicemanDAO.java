package DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import Connection.DBConnection;
import Model.ServicemanModel;

public class ServicemanDAO {
	public static void RegisterServiceman(ServicemanModel s) {
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "insert into serviceman(image,name,age,gender,contact,service,address,experience,email,password) values(?,?,?,?,?,?,?,?,?,?)";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, s.getImage());
			pst.setString(2, s.getName());
			pst.setInt(3, s.getAge());
			pst.setString(4, s.getGender());
			pst.setLong(5, s.getContact());
			pst.setString(6, s.getService());
			pst.setString(7, s.getAddress());
			pst.setInt(8, s.getExperience());
			pst.setString(9, s.getEmail());
			pst.setString(10, s.getPassword());
			pst.executeUpdate();
			System.out.println("data inserted.");
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	public static ServicemanModel LoginServiceman(String email, String password) {
		ServicemanModel s = null;
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "select * from serviceman where email=? and password=?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, email);
			pst.setString(2, password);
			ResultSet rs = pst.executeQuery();
			if (rs.next()) {
				s = new ServicemanModel();
				s.setId(rs.getInt("id"));
				s.setImage(rs.getString("image"));
				s.setName(rs.getString("name"));
				s.setAge(rs.getInt("age"));
				s.setGender(rs.getString("gender"));
				s.setContact(rs.getLong("contact"));
				s.setService(rs.getString("service"));
				s.setAddress(rs.getString("address"));
				s.setExperience(rs.getInt("experience"));
				s.setEmail(rs.getString("email"));
				s.setPassword(rs.getString("password"));
			}
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		return s;
	}

	public static void UpdateServiceman(ServicemanModel s) {
		try {
			Connection conn = DBConnection.createConnection();
			String sql = "update serviceman set image=?,name=?,age=?,gender=?,contact=?,service=?,address=?,experience=?,email=? where id=?";
			PreparedStatement pst = conn.prepareStatement(sql);
			pst.setString(1, s.getImage());
			pst.setString(2, s.getName());
			pst.setInt(3, s.getAge());
			pst.setString(4, s.getGender());
			pst.setLong(5, s.getContact());
			pst.setString(6, s.getService());
			pst.setString(7, s.getAddress());
			pst.setInt(8, s.getExperience());
			pst.setString(9, s.getEmail());
			pst.setInt(10, s.getId());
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
			String sql = "select * from serviceman where email = ? and password = ?";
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
			String sql = "update serviceman set password = ? where email = ?";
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

	public static boolean CheckOldEmail(String email) {
		boolean flag = false;
		try {
			Connection conn = DBConnection.createConnection();
			String checkEmail = "select email from serviceman where email = ?";

			PreparedStatement checkemail = conn.prepareStatement(checkEmail);

			checkemail.setString(1, email);
			ResultSet rs = checkemail.executeQuery();
			if (rs.next()) {
				flag = true;
			}
			System.out.println("email matched.");
		} catch (Exception e) {
			e.printStackTrace();
		}
		return flag;
	}

	public static List<ServicemanModel> getAllServiceman() {
		List<ServicemanModel> list = new ArrayList<ServicemanModel>();

		try {
			Connection conn = DBConnection.createConnection();
			String sql = "select * from serviceman";
			PreparedStatement pst = conn.prepareStatement(sql);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				ServicemanModel s = new ServicemanModel();
				s.setId(rs.getInt("id"));
				s.setImage(rs.getString("image"));
				s.setName(rs.getString("name"));
				s.setAge(rs.getInt("age"));
				s.setGender(rs.getString("gender"));
				s.setContact(rs.getLong("contact"));
				s.setService(rs.getString("service"));
				s.setAddress(rs.getString("address"));
				s.setExperience(rs.getInt("experience"));
				list.add(s);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
}
