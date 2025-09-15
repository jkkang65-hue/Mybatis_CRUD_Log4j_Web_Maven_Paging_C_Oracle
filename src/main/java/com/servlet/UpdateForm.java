package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.PersonDao;
import com.mybatis.MyBatisConnectionFactory;
import com.vo.Person;

/**
 * Servlet implementation class InsertPro
 */
@WebServlet("/updateForm.do")
public class UpdateForm extends HttpServlet {
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		doPost(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());

		int id = Integer.parseInt(request.getParameter("id"));

		//out.println("debug> id : " + id + "<br>");
		
		Person person = new Person();
		person = personDao.selectById(id);
		
		System.out.println("Debug> person : " + person);
		
		request.setAttribute("person", person);
		
		request.getRequestDispatcher("update_form.jsp").forward(request, response);
	}
}