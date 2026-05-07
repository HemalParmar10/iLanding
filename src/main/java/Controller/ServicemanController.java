package Controller;

import java.io.File;
import java.io.IOException;
import java.util.Random;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import DAO.ServicemanDAO;
import Model.ServicemanModel;
import send_mail.send_Email;

@WebServlet("/ServicemanController")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class ServicemanController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public ServicemanController() {
		super();
	}

	private String extractfilename(Part file) {
		String cd = file.getHeader("content-disposition");
		System.out.println(cd);
		String[] items = cd.split(";");
		for (String string : items) {
			if (string.trim().startsWith("filename")) {
				return string.substring(string.indexOf("=") + 2, string.length() - 1);
			}
		}
		return "";
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String action = request.getParameter("action");
		if (action.equalsIgnoreCase("register")) {
			String savePath = "C:\\Users\\parma\\eclipse-workspace\\iLanding\\src\\main\\webapp\\image\\serviceman";
			File fileSaveDir = new File(savePath);
			if (!fileSaveDir.exists()) {
				fileSaveDir.mkdir();
			}
			Part file1 = request.getPart("image");
			String fileName = extractfilename(file1);
			file1.write(savePath + File.separator + fileName);
			String filePath = savePath + File.separator + fileName;

			String savePath2 = "C:\\Users\\parma\\eclipse-workspace\\iLanding\\src\\main\\webapp\\image\\serviceman";
			File imgSaveDir = new File(savePath2);
			if (!imgSaveDir.exists()) {
				imgSaveDir.mkdir();
			}

			ServicemanModel s = new ServicemanModel();
			s.setImage(fileName);
			s.setName(request.getParameter("name"));
			s.setAge(Integer.parseInt(request.getParameter("age")));
			s.setGender(request.getParameter("gender"));
			s.setContact(Long.parseLong(request.getParameter("contact")));
			s.setService(request.getParameter("service"));
			s.setAddress(request.getParameter("address"));
			s.setExperience(Integer.parseInt(request.getParameter("experience")));
			s.setEmail(request.getParameter("email"));
			s.setPassword(request.getParameter("password"));
			System.out.println(s);
			ServicemanDAO.RegisterServiceman(s);
			response.sendRedirect("ServicemanLogin.jsp");
		} else if (action.equalsIgnoreCase("login")) {
			String email = request.getParameter("email");
			String password = request.getParameter("password");
			ServicemanModel s = ServicemanDAO.LoginServiceman(email, password);
			if (s != null) {
				HttpSession session = request.getSession();
				session.setAttribute("data", s);
				request.getRequestDispatcher("Serviceman-Home.jsp").forward(request, response);
			} else {
				request.setAttribute("msg", "Password is incorrect.");
				request.getRequestDispatcher("ServicemanLogin.jsp").forward(request, response);
			}
		} else if (action.equalsIgnoreCase("update")) {
			String savePath = "C:\\Users\\parma\\eclipse-workspace\\iLanding\\src\\main\\webapp\\image\\serviceman";
			File fileSaveDir = new File(savePath);
			if (!fileSaveDir.exists()) {
				fileSaveDir.mkdir();
			}

			// Get old image name
			String oldImage = request.getParameter("oldImage");

			// Read new image part
			Part filePart = request.getPart("image");
			String fileName = extractfilename(filePart);

			String finalImageName;

			if (fileName == null || fileName.equals("")) {
				// No new image uploaded → keep old image
				finalImageName = oldImage;
			} else {
				// New image uploaded → save it
				filePart.write(savePath + File.separator + fileName);
				finalImageName = fileName;
			}

			ServicemanModel s = new ServicemanModel();
			s.setId(Integer.parseInt(request.getParameter("id")));
			s.setImage(finalImageName);
			s.setName(request.getParameter("name"));
			s.setAge(Integer.parseInt(request.getParameter("age")));
			s.setGender(request.getParameter("gender"));
			s.setContact(Long.parseLong(request.getParameter("contact")));
			s.setService(request.getParameter("service"));
			s.setAddress(request.getParameter("address"));
			s.setExperience(Integer.parseInt(request.getParameter("experience")));
			s.setEmail(request.getParameter("email"));
			System.out.println(s);
			ServicemanDAO.UpdateServiceman(s);

			HttpSession session = request.getSession();
			session.setAttribute("data", s);

			request.getRequestDispatcher("Serviceman-Home.jsp").forward(request, response);
		} else if (action.equalsIgnoreCase("change Password")) {
			String email = request.getParameter("email");
			String op = request.getParameter("oldPassword");
			String np = request.getParameter("newPassword");
			String cp = request.getParameter("confirmPassword");
			boolean flag = ServicemanDAO.CheckOldPassword(email, op);
			if (flag == true) {
				if (np.equals(cp)) {
					ServicemanDAO.changePassword(email, np);
					response.sendRedirect("Serviceman-Home.jsp");
				} else {
					request.setAttribute("msg", "New and confirm new password not matched.");
					request.getRequestDispatcher("Serviceman-Change-Password.jsp").forward(request, response);
				}
			} else {
				request.setAttribute("msg", "Old password is incorrect.");
				request.getRequestDispatcher("Serviceman-Change-Password.jsp").forward(request, response);
			}
		} else if (action.equalsIgnoreCase("send OTP")) {
			String email = request.getParameter("email");
			Random r = new Random();
			int num = r.nextInt(100000, 999999);
			System.out.println(num);
			try {
				send_Email.sendOTP(email, num);
				request.setAttribute("otp", num);
				request.setAttribute("email", email);
				request.getRequestDispatcher("Serviceman-Verify-otp.jsp").forward(request, response);
			} catch (Exception e) {
				e.printStackTrace();
			}
		} else if (action.equalsIgnoreCase("verify")) {
			String email = request.getParameter("email");
			int otp1 = Integer.parseInt(request.getParameter("otp"));
			int otp2 = Integer.parseInt(request.getParameter("otp1"));
			if (otp1 == otp2) {
				request.setAttribute("email", email);
				request.getRequestDispatcher("Serviceman-new-Password.jsp").forward(request, response);
			} else {
				request.setAttribute("msg", "OTP not matched");
				request.setAttribute("otp", otp1);
				request.setAttribute("email", email);
				request.getRequestDispatcher("Serviceman-Verify-otp.jsp").forward(request, response);
			}
		} else if (action.equalsIgnoreCase("update password")) {
			String email = request.getParameter("email");
			String np = request.getParameter("newPassword");
			String cnp = request.getParameter("confirmPassword");
			if (np.equals(cnp)) {
				ServicemanDAO.changePassword(email, np);
				response.sendRedirect("ServicemanLogin.jsp");
			} else {
				request.setAttribute("msg", "New and confirm new password not matched.");
				request.getRequestDispatcher("Serviceman-new-Password.jsp").forward(request, response);
			}
		} else {
			System.out.println("Something Went Wrong!");
		}
	}
}
