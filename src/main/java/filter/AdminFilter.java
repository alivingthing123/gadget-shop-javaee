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

@WebFilter("/admin/*") // * all possible path
public class AdminFilter implements Filter{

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
		
		// admin/login => show login form (no security)
		// admin/logout => to logout (no secrity)
		if(uri.contains("admin/login")||
				uri.contains("admin/logout") || uri.contains("admin/uploads")) {
			
			chain.doFilter(request, respoend); // no need to check
		}
		else {
			// admin/dashbord
			if(session == null) {
				respoend.sendRedirect("login");
			}
			else if(session != null) {
				User user=(User) session.getAttribute("loggedUser");
				if( user!= null && user.getRole().equals("ADMIN")) {
					// if admin -> permit for dashboard
					chain.doFilter(request, respoend);
				}else {
					respoend.sendRedirect("login");
				}
			}
		}
			
		
	}

	

}
