package vn.iotstar.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import vn.iotstar.service.UserService;
import vn.iotstar.service.UserServiceImpl;

import java.io.IOException;

/**
 * Servlet implementation class ForgotPasswordController
 */
@WebServlet(urlPatterns = { "/forgot" })
public class ForgotPasswordController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public ForgotPasswordController() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		req.setCharacterEncoding("UTF-8");
		resp.setCharacterEncoding("UTF-8");

		String email = req.getParameter("email");
		String password = req.getParameter("password");
		String confirm = req.getParameter("confirmPassword");

		if (email == null || email.isBlank() || password == null || password.isBlank() || confirm == null
				|| confirm.isBlank()) {
			req.setAttribute("error", "Vui lòng nhập đầy đủ thông tin.");
			req.getRequestDispatcher("/forgot.jsp").forward(req, resp);
			return;
		}
		if (!password.equals(confirm)) {
			req.setAttribute("error", "Mật khẩu nhập lại không khớp.");
			req.getRequestDispatcher("/forgot.jsp").forward(req, resp);
			return;
		}

		UserService userService = new UserServiceImpl();
		
		boolean ok = userService.resetPasswordByEmail(email.trim(), password);
		if (ok) {
			req.setAttribute("msg", "Đặt lại mật khẩu thành công. Vui lòng đăng nhập.");
			req.getRequestDispatcher("/forgot.jsp").forward(req, resp);
		} else {
			req.setAttribute("error", "Không tìm thấy tài khoản theo email này.");
			req.getRequestDispatcher("/forgot.jsp").forward(req, resp);
		}
	}

}
