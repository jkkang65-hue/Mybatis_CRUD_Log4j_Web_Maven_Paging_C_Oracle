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
@WebServlet("/updatePro.do")
public class UpdatePro extends HttpServlet {
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		doPost(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());

		Person person = new Person();
		
		person.setId(Integer.parseInt(request.getParameter("id")));
		person.setName(request.getParameter("name"));
		person.setSex(request.getParameter("sex"));
		person.setAge(Integer.parseInt(request.getParameter("age")));	
		
		personDao.update(person);

		response.sendRedirect("personServlet.do");
	}
}