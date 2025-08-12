package talentsync.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;

import talentsync.entities.Profile;
import talentsync.dao.ProfileDAO;
import talentsync.connectionprovider.ConnectionProvider;

@WebServlet("/ProfileServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, maxFileSize = 5 * 1024 * 1024, maxRequestSize = 10 * 1024 * 1024)
public class ProfileServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String education = request.getParameter("education");
        String workExperience = request.getParameter("workExperience");
        String about = request.getParameter("about");
        String skills = request.getParameter("skills");
        String userId = request.getParameter("userId");

        Part profilePicturePart = request.getPart("profilePicture");
        Part resumePart = request.getPart("resume");

        String profilePictureFileName = getFileName(profilePicturePart);
        String resumeFileName = getFileName(resumePart);

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }
        

        int userIdInt;
        try {
            userIdInt = Integer.parseInt(userId);
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("message", "Invalid User ID.");
            response.sendRedirect(request.getContextPath() + "/Profile_Display.jsp");
            return;
        }

        Profile profile = new Profile();
        profile.setUserId(userIdInt);
        profile.setFirstName(firstName);
        profile.setLastName(lastName);
        profile.setEmail(email);
        profile.setPhone(phone);
        profile.setAddress(address);
        profile.setEducation(education);
        profile.setWorkExperience(workExperience);
        profile.setSkills(skills);
        profile.setAbout(about);

        ProfileDAO profileDAO = new ProfileDAO();

        try {
            
            if (profilePicturePart != null && profilePictureFileName != null && !profilePictureFileName.isEmpty()) {
                profilePicturePart.write(uploadPath + File.separator + profilePictureFileName);
                profile.setProfilePicture("uploads/" + profilePictureFileName);
            }

            if (resumePart != null && resumeFileName != null && !resumeFileName.isEmpty()) {
                resumePart.write(uploadPath + File.separator + resumeFileName);
                profile.setResume("uploads/" + resumeFileName);
            }

            System.out.println("Profile fetched: " + profile);

            
            boolean saved = profileDAO.saveProfile(profile);

            if (saved) {
            	request.getSession().setAttribute("profile", profile);
                request.getSession().setAttribute("message", "Profile created successfully!");
            } else {
                request.getSession().setAttribute("message", "Error creating profile.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("message", "Internal error: " + e.getMessage());
        }

        response.sendRedirect(request.getContextPath() + "/jobseeker_dashboard.jsp");
    }

    private String getFileName(Part part) {
        if (part == null) return null;
        for (String cd : part.getHeader("content-disposition").split(";")) {
            if (cd.trim().startsWith("filename")) {
                String fileName = cd.substring(cd.indexOf('=') + 1).trim().replace("\"", "");
                return fileName.isEmpty() ? null : fileName;
            }
        }
        return null;
    }
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Suppose you get userId from request or session (logged-in user)
        int userId = 3; // example

        ProfileDAO profileDAO = new ProfileDAO();
        Profile profile = profileDAO.getProfileByUserId(userId);

        if (profile != null) {
            HttpSession session = request.getSession();
            session.setAttribute("profile", profile);
        }

        request.getRequestDispatcher("Profile.jsp").forward(request, response);
    }


}
