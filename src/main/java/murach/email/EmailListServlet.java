package murach.email;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import murach.business.User;
import murach.data.UserDB;
import murach.data.UserIO08;

@WebServlet("/home/08")
public class EmailListServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {
        String url = "/08/index.jsp";
        User user = new User();
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");

            user = new User(firstName, lastName, email);
            UserDB.insert(user);
            url = "/08/thanks.jsp";
        }

        request.setAttribute("user", user);
        request.setAttribute("currentDate", new Date());
        String path = getServletContext().getRealPath("/WEB-INF/EmailList.txt");
        ArrayList<User> users = UserIO08.getUsers(path);
        request.setAttribute("users", users);

        getServletContext()
            .getRequestDispatcher(url)
            .forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {
        doPost(request, response);
    }
}