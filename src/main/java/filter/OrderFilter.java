package filter;

import java.io.IOException;

import entity.User;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter("/orders/*") // * all possible path
public class OrderFilter implements Filter{

	@Override
	public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain)
			throws IOException, ServletException {
		
		//Change ServletRequest to HttpServeltRequest		
		HttpServletRequest request=(HttpServletRequest) req;
		
		HttpServletResponse respoend=(HttpServletResponse) resp;
		
		
		//get current uri
		String uri=request.getRequestURI();
		//get current session
		HttpSession session=request.getSession(false);
		
		
		
			// user login or not
			if(session == null) {
				respoend.sendRedirect("login?mode=ALERT");
			}
			else if(session != null) {
				User user=(User) session.getAttribute("loginUser");
				if( user!= null && user.getRole().equals("USER")) {
					// if user -> permit for product order
					chain.doFilter(request, respoend);
				}else {
					respoend.sendRedirect("login?mode=ALERT");
				}
			}
		
			
		
	}

	

}
