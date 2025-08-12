package talentsync.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Paths;

import talentsync.entities.apply;
import talentsync.entities.education_details;
import talentsync.entities.certificate;
import talentsync.entities.ContactMessage;
import talentsync.dao.UserDao;
import talentsync.entities.User;
import talentsync.entities.UserRole;

@WebServlet("/UserController")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1 MB
    maxFileSize = 1024 * 1024 * 10,  // 10 MB
    maxRequestSize = 1024 * 1024 * 50 // 50 MB
)
public class UserController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        UserDao dao = new UserDao();
        HttpSession session = request.getSession();

        try {
            if ("register".equals(action)) {
                String email = request.getParameter("email");
                String password = request.getParameter("password");
                String name = request.getParameter("name");

                int roleId = 1;  

                User user = new User();
               
                user.setEmail(email);
                user.setPassword(password);
                user.setName(name);
                user.setRole_id(roleId);

                int res = dao.registerUser(user);

                if (res > 0) {
                    session.setAttribute("message", "User registered successfully!");
                    response.sendRedirect(request.getContextPath() + "/jobseeker_dashboard.jsp");
                } else {
                    session.setAttribute("message", "Registration failed.");
                    response.sendRedirect(request.getContextPath() + "/SignUp.jsp");
                }
            } 
            else if ("add".equalsIgnoreCase(action)) {
                String roleIdStr = request.getParameter("role_id");
                String roleName = request.getParameter("role_name");

                try {
                    int roleId = Integer.parseInt(roleIdStr);
                    UserRole role = new UserRole(roleId, roleName);

                    int res = dao.addRole(role);
                    if (res > 0) {
                        session.setAttribute("message", "Role added successfully.");
                    } else {
                        session.setAttribute("message", "Failed to add role.");
                    }
                } catch (NumberFormatException e) {
                    session.setAttribute("message", "Invalid role ID.");
                }

                response.sendRedirect(request.getContextPath() + "/manage_roles.jsp");

            } 
            else if ("delete".equalsIgnoreCase(action)) {
                String roleIdStr = request.getParameter("role_id");
                try {
                    int roleId = Integer.parseInt(roleIdStr);
                    int res = dao.deleteRole(roleId);
                    if (res > 0) {
                        session.setAttribute("message", "Role deleted successfully.");
                    } else {
                        session.setAttribute("message", "Failed to delete role.");
                    }
                } catch (NumberFormatException e) {
                    session.setAttribute("message", "Invalid role ID.");
                }
                response.sendRedirect(request.getContextPath() + "/manage_roles.jsp");

            } 
            else if ("update".equalsIgnoreCase(action)) {
                String roleIdStr = request.getParameter("role_id");
                String roleName = request.getParameter("role_name");
                try {
                    int roleId = Integer.parseInt(roleIdStr);
                    UserRole role = new UserRole(roleId, roleName);
                    int res = dao.updateRole(role);
                    if (res > 0) {
                        session.setAttribute("message", "Role updated successfully.");
                    } else {
                        session.setAttribute("message", "Failed to update role.");
                    }
                } catch (NumberFormatException e) {
                    session.setAttribute("message", "Invalid role ID.");
                }
                response.sendRedirect(request.getContextPath() + "/manage_roles.jsp");
            }
         // Login logic
    		else if ("login".equals(action)) {
    			String email = request.getParameter("email");
    			String password = request.getParameter("password");

    			User user = dao.getUserByEmail(email);

    			if (user != null && password.equals(user.getPassword())) {
    				session.setAttribute("user", user);
    				session.setAttribute("message", "Login successful!");
    				response.sendRedirect(request.getContextPath() + "/jobseeker_dashboard.jsp");
    			} else {
    				session.setAttribute("message", "Invalid email or password.");
    				response.sendRedirect(request.getContextPath() + "/Login.jsp");
    			}
    		}

    		// update password controller logic
    		else if ("changePassword".equals(action)) {
    			String email = request.getParameter("email");
    			String currentPassword = request.getParameter("currentPassword");
    			String newPassword = request.getParameter("newPassword");

    			User user = dao.getUserByEmail(email);

    			if (user != null && user.getPassword().equals(currentPassword)) {
    				// If you're using hashed passwords, use BCrypt.checkpw(currentPassword,
    				// user.getPassword())

    				int res = dao.updatePassword(email, newPassword);

    				if (res > 0) {
    					session.setAttribute("message", "Password changed successfully.");
    				} else {
    					session.setAttribute("message", "Failed to update password.");
    				}
    			} else {
    				session.setAttribute("message", "Invalid email or current password.");
    			}
    			response.sendRedirect("/ForgetPassword.jsp");
    		}
        	// contact message usercontroller logic
    		else if ("contact".equals(action)) {
    			String name = request.getParameter("name");
    			String email = request.getParameter("email");
    			String message = request.getParameter("message");

    			ContactMessage contact = new ContactMessage();
    			contact.setName(name);
    			contact.setEmail(email);
    			contact.setMessage(message);

    			boolean success = dao.saveContactMessage(contact);

    			if (success) {
    				session.setAttribute("message", "Thanks for contacting us!");
    			} else {
    				session.setAttribute("message", "Failed to send message. Try again.");
    			}

    			response.sendRedirect("contact.jsp");
    		}
    		else if ("applyCertificate".equals(action)) {
    			// Get profileId from session first (preferable)
    			Integer profileId = (Integer) session.getAttribute("profile_id");

    			// Or get from request if you are sending it as a hidden field
    			if (profileId == null) {
    				String profileIdStr = request.getParameter("profileId");
    				if (profileIdStr != null && !profileIdStr.isEmpty()) {
    					try {
    						profileId = Integer.parseInt(profileIdStr);
    					} catch (NumberFormatException e) {
    						profileId = null;
    					}
    				}
    			}

//                if (profileId == null) {
//                    // Profile ID is missing -> user not logged in or session expired
//                    session.setAttribute("message", "Please log in first.");
//                    response.sendRedirect("profile.jsp");
//                    return; // Important to stop further processing
//                }

    			String certificateName = request.getParameter("certificate");
    			String duration = request.getParameter("duration");
    			String certificateLink = request.getParameter("certificatelink");

    			if (certificateName == null || duration == null || certificateLink == null
    					|| certificateName.trim().isEmpty() || duration.trim().isEmpty()
    					|| certificateLink.trim().isEmpty()) {
    				session.setAttribute("message", "Please fill in all certificate details.");
    				response.sendRedirect(request.getContextPath() + "/JobSeeker/Certificate.jsp");
    				return;
    			}

    			certificate cert = new certificate();
    			cert.setProfileId(profileId);
    			cert.setCertificate(certificateName);
    			cert.setDuration(duration);
    			cert.setCertificateLink(certificateLink);

    			UserDao userDao = new UserDao();
    			boolean result = userDao.saveCertificate(cert);

    			if (result) {
    				session.setAttribute("message", "Certificate added successfully!");
    				response.sendRedirect(request.getContextPath() + "/Profile.jsp");
    			} else {
    				session.setAttribute("message", "Failed to add certificate.");
    				response.sendRedirect(request.getContextPath() + "/Certificate.jsp");
    			}
    		}
        	// education details logic
    		else if ("applyEducation".equals(action)) {
    			// If you want to hardcode userId or get it from request parameter:
    			// Example: hardcoded userId = 1;
    			int userId = 2; // hardcoded user id

    			// Or, if userId is sent as a hidden input in the form:
    			// int userId = Integer.parseInt(request.getParameter("user_id"));

    			String degree = request.getParameter("degree");
    			String institution = request.getParameter("institution");

    			int yearOfPassing;
    			try {
    				yearOfPassing = Integer.parseInt(request.getParameter("year_of_passing"));
    			} catch (NumberFormatException e) {
    				request.setAttribute("message", "Invalid year of passing.");
    				request.getRequestDispatcher("/Education_Details.jsp").forward(request, response);
    				return;
    			}

    			BigDecimal percentage;
    			try {
    				percentage = new BigDecimal(request.getParameter("percentage"));
    			} catch (NumberFormatException e) {
    				request.setAttribute("message", "Invalid percentage value.");
    				request.getRequestDispatcher("/Education_Details.jsp").forward(request, response);
    				return;
    			}

    			education_details education = new education_details(userId, degree, institution, yearOfPassing, percentage);
    			UserDao userDao = new UserDao();
    			boolean result = userDao.saveEducationDetails(education);

    			if (result) {
    				request.setAttribute("message", "Education details added successfully!");
    				request.getRequestDispatcher("/Profile.jsp").forward(request, response);
    			} else {
    				request.setAttribute("message", "Failed to add education details.");
    				request.getRequestDispatcher("/Education_Details.jsp").forward(request, response);
    			}
    		}
         // apply for a job
    		else if ("applyjob".equals(action)) {
    			String fullname = request.getParameter("fullname");
    			String email = request.getParameter("email");
    			Part resumePart = request.getPart("resume");
    			String resumeFileName = Paths.get(resumePart.getSubmittedFileName()).getFileName().toString();
    			if (fullname == null || email == null || resumeFileName == null || fullname.isEmpty() || email.isEmpty()
    					|| resumeFileName.isEmpty()) {
    				session.setAttribute("message", "All fields are required.");
    				response.sendRedirect("/Job_Deatils.jsp");
    				return;
    			}
    			String savePath = getServletContext().getRealPath("") + File.separator + "uploads" + File.separator;
    			File fileSaveDir = new File(savePath);
    			if (!fileSaveDir.exists()) {
    				fileSaveDir.mkdir();
    			}
    			try {
    				resumePart.write(savePath + resumeFileName);
    			} catch (IOException e) {
    				session.setAttribute("message", "Failed to upload resume. Please try again.");
    				response.sendRedirect("JobSeeker/Apply.jsp");
    				return;
    			}
    			apply aply = new apply(fullname, email, resumeFileName);
    			boolean res = dao.applyJob(aply);
    			if (res) {
    				session.setAttribute("message", "Application submitted successfully!");
    				response.sendRedirect("/ApplicationSuccess.jsp");
    			} else {
    				session.setAttribute("message", "Application failed. Please try again.");
    				response.sendRedirect("/Apply.jsp");
    			}
    		}

            
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "An unexpected error occurred.");
            response.sendRedirect(request.getContextPath() + "/SignUp.jsp");
        }
    }
    
}
