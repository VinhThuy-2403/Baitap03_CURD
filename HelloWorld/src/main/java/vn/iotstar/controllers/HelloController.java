package vn.iotstar.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

/**
 * Servlet implementation class HelloController
 */
@WebServlet(urlPatterns = {"/HelloController", "/home"})
public class HelloController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public HelloController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// B1: Nhan tham so cua request
		String name = request.getParameter("ten");
		// B2: Xu li tham so
		// B3: Phan hoi ket qua
		
		response.setContentType("text/html");
		PrintWriter out = response.getWriter();
		out.println("Hello " + name);
		out.close();
//		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		// B1: Nhan tham so cua request
				String name = request.getParameter("ten");
				// B2: Xu li tham so
				// B3: Phan hoi ket qua
				
				response.setContentType("text/html");
				PrintWriter out = response.getWriter();
				out.println("Hello " + name);
				out.close();
	}

}
