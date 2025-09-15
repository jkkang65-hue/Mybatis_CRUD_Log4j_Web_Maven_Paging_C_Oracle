package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.PersonDao;
import com.mybatis.MyBatisConnectionFactory;

@WebServlet("/delete.do")
public class Delete extends HttpServlet {
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		doPost(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());

		int id = Integer.parseInt(request.getParameter("id"));

		personDao.delete(id);

		response.sendRedirect("personServlet.do");
	}
}