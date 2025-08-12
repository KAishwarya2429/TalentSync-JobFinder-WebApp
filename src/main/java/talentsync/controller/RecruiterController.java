package talentsync.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.MultipartConfig;

import java.sql.Connection;
import java.sql.SQLException;

import java.io.File;
import java.io.IOException;
import java.nio.file.Path;
import java.util.List;

import talentsync.entities.RecruiterPost;

import java.util.Arrays;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalTime;
import java.io.IOException;

import talentsync.entities.Candidate;
import talentsync.entities.InterviewSchedule;
import talentsync.entities.JobPosted;
import talentsync.entities.Message;
import talentsync.entities.RecruiterProfile;
import talentsync.entities.RecruiterRegister;
//import RecruiterEntities.JobPosted;
//import RecruiterEntities.Candidate;
//import RecruiterEntities.RecruiterProfile;
import talentsync.connectionprovider.ConnectionProvider;
import talentsync.dao.*;

@WebServlet("/RecruiterController")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
		maxFileSize = 1024 * 1024 * 10, // 10 MB
		maxRequestSize = 1024 * 1024 * 15 // 15 MB
)
public class RecruiterController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private RecruiterDao dao;

	public RecruiterController() {
		super();
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getParameter("action");
		HttpSession session = request.getSession();

		if ("register".equals(action)) {
			String fullname = request.getParameter("fullname");
			String email = request.getParameter("email");
			String password = request.getParameter("password");
			String role = "recruiter";

			if (RecruiterDao.emailExists(email)) {
				session.setAttribute("message", "Email already registered.");
				response.sendRedirect(request.getContextPath() + "/Recruiter_Register.jsp"); // redirect to
																								// registration
																								// form
			} else {
				RecruiterRegister recruiter = new RecruiterRegister();
				recruiter.setFullname(fullname);
				recruiter.setEmail(email);

				// TODO: hash the password before storing for security
				recruiter.setPassword(password);

				recruiter.setRole(role);

				boolean success = RecruiterDao.registerRecruiter(recruiter);
				if (success) {
					session.setAttribute("message", "Registration successful! Please login.");
					response.sendRedirect(request.getContextPath() + "/recruiter_dashboard.jsp"); // redirect
																									// to login
																									// page
				} else {
					session.setAttribute("message", "Registration failed. Try again.");
					response.sendRedirect(request.getContextPath() + "/Recruiter_Register.jsp");
				}
			}
		} else if ("login".equals(action)) {
			String email = request.getParameter("email");
			String password = request.getParameter("password");

			RecruiterRegister recruiter = RecruiterDao.login(email, password);

			if (recruiter != null) {
				session.setAttribute("recruiter", recruiter);
				response.sendRedirect(request.getContextPath() + "/recruiter_dashboard.jsp");
			} else {
				session.setAttribute("message", "Invalid email or password.");
				response.sendRedirect(request.getContextPath() + "/Recruiter_Login.jsp");
			}
		} else if ("addJob".equals(action)) {
			try {
				String recruiterIdStr = request.getParameter("recruiter_id");
				String salaryStr = request.getParameter("salary");
				String experienceStr = request.getParameter("experience");

				if (recruiterIdStr == null || salaryStr == null || experienceStr == null || recruiterIdStr.isEmpty()
						|| salaryStr.isEmpty() || experienceStr.isEmpty()) {
					session.setAttribute("message", "All fields are required.");
					response.sendRedirect(request.getContextPath() + "/RecruiterJobs.jsp");
					return;
				}

				int recruiterId = Integer.parseInt(recruiterIdStr);
				int salary = Integer.parseInt(salaryStr);
				int requiredExperience = Integer.parseInt(experienceStr);

				String jobTitle = request.getParameter("job_title");
				String companyTitle = request.getParameter("company");
				String location = request.getParameter("location");
				String jobType = request.getParameter("jobType");
				String jobDescription = request.getParameter("description");

				JobPosted job = new JobPosted();
				job.setRecruiterId(recruiterId);
				job.setJobTitle(jobTitle);
				job.setCompanyTitle(companyTitle);
				job.setLocation(location);
				job.setJobType(jobType);
				job.setSalary(String.valueOf(salary));
				job.setRequiredExperience(String.valueOf(requiredExperience));
				job.setJobDescription(jobDescription);

				boolean success = RecruiterDao.addJob(job);

				if (success) {
					session.setAttribute("message", "Job posted successfully.");
					response.sendRedirect(request.getContextPath() + "/recruiter_dashboard.jsp");
				} else {
					session.setAttribute("message", "Failed to post job. Please try again.");
					response.sendRedirect(request.getContextPath() + "/RecruiterJobs.jsp");
				}

			} catch (Exception e) {
				e.printStackTrace();
				session.setAttribute("message", "Something went wrong. Please check your input.");
				response.sendRedirect(request.getContextPath() + "/RecruiterJobs.jsp");
			}
		} else if ("addCandidate".equals(action)) {
			try {
				String recruiterIdStr = request.getParameter("recruiterId");
				if (recruiterIdStr == null || recruiterIdStr.trim().isEmpty()) {
					session.setAttribute("message", "Recruiter ID is required.");
					response.sendRedirect(request.getContextPath() + "/add_candidate.jsp");
					return;
				}

				int recruiterId = Integer.parseInt(recruiterIdStr);
				String candidateName = request.getParameter("candidateName");
				String email = request.getParameter("email");
				String appliedFor = request.getParameter("appliedFor");
				String candidateAction = request.getParameter("candidateAction");

				Part resumePart = request.getPart("resume");
				if (resumePart == null || resumePart.getSize() == 0) {
					session.setAttribute("message", "Please upload a resume file.");
					response.sendRedirect(request.getContextPath() + "/add_candidate.jsp");
					return;
				}

				String originalFileName = Path.of(resumePart.getSubmittedFileName()).getFileName().toString();
				String extension = originalFileName.substring(originalFileName.lastIndexOf('.') + 1).toLowerCase();
				if (!List.of("pdf", "doc", "docx").contains(extension)) {
					session.setAttribute("message", "Invalid file type. Upload PDF or Word files only.");
					response.sendRedirect(request.getContextPath() + "/add_candidate.jsp");
					return;
				}

				String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
				File uploadDir = new File(uploadPath);
				if (!uploadDir.exists())
					uploadDir.mkdirs();

				String uniqueFileName = System.currentTimeMillis() + "_" + originalFileName;
				resumePart.write(uploadPath + File.separator + uniqueFileName);

				Candidate candidate = new Candidate();
				candidate.setRecruiterId(recruiterId);
				candidate.setCandidateName(candidateName);
				candidate.setEmail(email);
				candidate.setAppliedFor(appliedFor);
				candidate.setResume("uploads/" + uniqueFileName);
				candidate.setAction(candidateAction);
				candidate.setAppliedAt(new Timestamp(System.currentTimeMillis()));

				RecruiterDao recruiterDao = new RecruiterDao();
				boolean success = recruiterDao.insertCandidate(candidate);

				String message = success ? "Candidate added successfully."
						: "Failed to add candidate. Please try again.";
				session.setAttribute("message", message);
				response.sendRedirect(
						request.getContextPath() + (success ? "/CandidatesApplied.jsp" : "/add_candidate.jsp"));

			} catch (Exception e) {
				e.printStackTrace();
				session.setAttribute("message", "Error occurred: " + e.getMessage());
				response.sendRedirect(request.getContextPath() + "/add_candidate.jsp");
			}
		} else if ("list".equals(action)) {
			List<RecruiterProfile> listProfiles = dao.getAllRecruiterProfiles();
			request.setAttribute("listProfiles", listProfiles);
			RequestDispatcher dispatcher = request.getRequestDispatcher("recruiterProfileList.jsp");
			dispatcher.forward(request, response);

		} else if ("new".equals(action)) {
			RequestDispatcher dispatcher = request.getRequestDispatcher("recruiterProfileForm.jsp");
			dispatcher.forward(request, response);

		} else if ("insert".equals(action)) {
			// HttpSession session = request.getSession();

			// Validate and parse recruiterId
			String recruiterIdStr = request.getParameter("recruiterId");
			int recruiterId = 0;
			if (recruiterIdStr != null && !recruiterIdStr.trim().isEmpty()) {
				try {
					recruiterId = Integer.parseInt(recruiterIdStr);
				} catch (NumberFormatException e) {
					session.setAttribute("message", "Invalid recruiter ID format.");
					response.sendRedirect("RecruiterController?action=new");
					return; // stop processing
				}
			} else {
				session.setAttribute("message", "Recruiter ID is missing.");
				response.sendRedirect("RecruiterController?action=new");
				return; // stop processing
			}

			// Get other parameters (add validation if needed)
			String firstName = request.getParameter("firstName");
			String lastName = request.getParameter("lastName");
			String phoneNumber = request.getParameter("phoneNumber");
			String companyName = request.getParameter("companyName");
			String designation = request.getParameter("designation");
			String address = request.getParameter("address");
			String profileDescription = request.getParameter("profileDescription");
			String linkedinProfile = request.getParameter("linkedinProfile");
			String resume = request.getParameter("resume");

			// Optional: Validate required fields like firstName, lastName, phoneNumber etc.
			if (firstName == null || firstName.trim().isEmpty()) {
				session.setAttribute("message", "First name is required.");
				response.sendRedirect("RecruiterController?action=new");
				return;
			}
			// Add similar validation for other required fields if necessary

			RecruiterProfile newProfile = new RecruiterProfile(recruiterId, firstName, lastName, phoneNumber,
					companyName, designation, address, profileDescription, linkedinProfile, resume);

			try {
				boolean inserted = dao.insertRecruiterProfile(newProfile);

				if (inserted) {
					session.setAttribute("message", "Profile created successfully.");
					response.sendRedirect("RecruiterController?action=list");
				} else {
					session.setAttribute("message", "Failed to create profile. Please try again.");
					response.sendRedirect("RecruiterController?action=new");
				}
			} catch (SQLException e) {
				e.printStackTrace();
				session.setAttribute("message", "Error occurred while creating profile. Please try again later.");
				response.sendRedirect("RecruiterController?action=new");
			}
		} else if ("edit".equals(action)) {
			int profileId = Integer.parseInt(request.getParameter("profileId"));
			try {
				RecruiterProfile existingProfile = dao.getRecruiterProfileById(profileId);
				request.setAttribute("profile", existingProfile);
				RequestDispatcher dispatcher = request.getRequestDispatcher("recruiterProfileForm.jsp");
				dispatcher.forward(request, response);
			} catch (SQLException e) {
				e.printStackTrace();
				session.setAttribute("message", "Error retrieving profile. Please try again later.");
				response.sendRedirect("RecruiterController?action=list");
			}
		} else if ("update".equals(action)) {
			int profileId = Integer.parseInt(request.getParameter("profileId"));
			int recruiterId = Integer.parseInt(request.getParameter("recruiterId"));
			String firstName = request.getParameter("firstName");
			String lastName = request.getParameter("lastName");
			String phoneNumber = request.getParameter("phoneNumber");
			String companyName = request.getParameter("companyName");
			String designation = request.getParameter("designation");
			String address = request.getParameter("address");
			String profileDescription = request.getParameter("profileDescription");
			String linkedinProfile = request.getParameter("linkedinProfile");
			String resume = request.getParameter("resume");

			RecruiterProfile profile = new RecruiterProfile(profileId, recruiterId, firstName, lastName, phoneNumber,
					companyName, designation, address, profileDescription, linkedinProfile, resume);

			try {
				boolean updated = dao.updateRecruiterProfile(profile);

				if (updated) {
					session.setAttribute("message", "Profile updated successfully.");
					response.sendRedirect("RecruiterController?action=list");
				} else {
					session.setAttribute("message", "Failed to update profile. Please try again.");
					response.sendRedirect("RecruiterController?action=edit&profileId=" + profileId);
				}
			} catch (SQLException e) {
				e.printStackTrace();
				session.setAttribute("message", "Database error occurred. Please try again later.");
				response.sendRedirect("RecruiterController?action=edit&profileId=" + profileId);
			}
		} else if ("delete".equals(action)) {
			int profileId = Integer.parseInt(request.getParameter("profileId"));

			try {
				boolean deleted = dao.deleteRecruiterProfile(profileId);

				if (deleted) {
					session.setAttribute("message", "Profile deleted successfully.");
				} else {
					session.setAttribute("message", "Failed to delete profile. Please try again.");
				}
			} catch (SQLException e) {
				e.printStackTrace(); // Log the error for debugging
				session.setAttribute("message", "Error occurred while deleting profile.");
			}

			response.sendRedirect("RecruiterController?action=list");
		} else if ("submitPost".equals(action)) {
		    try {
		        RecruiterRegister recruiter = (RecruiterRegister) session.getAttribute("recruiter");

		        
		        int recruiterId = 1;
		        String content = request.getParameter("postContent");
		        Part filePart = request.getPart("postImage");

		        String imagePath = null;
		        if (filePart != null && filePart.getSize() > 0) {
		            String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();
		            String uploadPath = getServletContext().getRealPath("") + File.separator + "post_uploads";
		            File uploadDir = new File(uploadPath);
		            if (!uploadDir.exists()) uploadDir.mkdirs();
		            filePart.write(uploadPath + File.separator + fileName);
		            imagePath = "post_uploads/" + fileName;
		        }

		        RecruiterPost post = new RecruiterPost(recruiterId, content, imagePath,
		                new Timestamp(System.currentTimeMillis()));

		        // FIX: Use the correct DAO
		        RecruiterDao dao = new RecruiterDao();
		        boolean success = dao.savePost(post);

		        session.setAttribute("message", success ? "Post submitted successfully." : "Failed to submit post.");
		        response.sendRedirect(request.getContextPath() + "/recruiter_dashboard.jsp");

		    } catch (Exception e) {
		        e.printStackTrace();
		        session.setAttribute("message", "An error occurred while submitting the post.");
		        response.sendRedirect(request.getContextPath() + "/create_post.jsp");
		    }
		}
		else if ("interviewschedule".equals(action)) {
		    try {
		        // Retrieve parameters
		        int candidateId = 5;
		        int interviewId = Integer.parseInt(request.getParameter("interview_id"));
		        String candidateName = request.getParameter("candidate_name");
		        String appliedFor = request.getParameter("applied_for");
		        String dateStr = request.getParameter("date");
		        String timeStr = request.getParameter("time");
		        String status = request.getParameter("status");

		        // Parse date & time
		        LocalDate date = LocalDate.parse(dateStr);  // format: yyyy-MM-dd
		        LocalTime time = LocalTime.parse(timeStr);  // format: HH:mm

		        // Build model
		        InterviewSchedule schedule = new InterviewSchedule();
		        schedule.setCandidateId(candidateId);
		        schedule.setInterviewId(interviewId);
		        schedule.setCandidateName(candidateName);
		        schedule.setAppliedFor(appliedFor);
		        schedule.setDate(date);
		        schedule.setTime(time);
		        schedule.setStatus(status);

		        System.out.println("candidate_id: " + request.getParameter("candidate_id"));
		        System.out.println("interview_id: " + request.getParameter("interview_id"));

		        
		        // Save to DB
		        boolean result = RecruiterDao.scheduleInterview(schedule);

		        if (result) {
		            request.setAttribute("message", "✅ Interview Scheduled Successfully!");
		            response.sendRedirect(request.getContextPath() + "/interviewschedule.jsp");
		        } else {
		            request.setAttribute("message", "❌ Failed to Schedule Interview.");
		            response.sendRedirect(request.getContextPath() + "/scheduleform.jsp");
		        }


		    } catch (Exception e) {
		        e.printStackTrace();
		        request.setAttribute("message", "⚠️ Error: " + e.getMessage());
		        response.sendRedirect(request.getContextPath() + "/scheduleform.jsp");
		    }
		}
		else if ("saveMessage".equals(action)) {
		    String name = request.getParameter("name");
		    String email = request.getParameter("email");
		    String subject = request.getParameter("subject");
		    String messageText = request.getParameter("message");

		    Message msg = new Message();
		    msg.setName(name);
		    msg.setEmail(email);
		    msg.setSubject(subject);
		    msg.setMessage(messageText);

		    RecruiterDao dao = new RecruiterDao();
		    boolean success = dao.saveMessage(msg);

		    if (success) {
		        response.sendRedirect("success.jsp"); // optional success page
		    } else {
		        response.sendRedirect("error.jsp");
		    }
		}


	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getParameter("action");

		if (action == null) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Action is missing.");
			return;
		}

		switch (action) {
		case "new":
			request.getRequestDispatcher("/RecruiterProfile.jsp").forward(request, response);
			break;

		case "list":
			List<RecruiterProfile> listProfiles = dao.getAllRecruiterProfiles();
			request.setAttribute("listProfiles", listProfiles);
			request.getRequestDispatcher("recruiterProfileList.jsp").forward(request, response);
			break;

		case "showPostedJobs":
			HttpSession session = request.getSession(false);
			RecruiterRegister recruiter = (RecruiterRegister) session.getAttribute("recruiter");

			if (recruiter != null) {
				int recruiterId = 1;
				List<JobPosted> jobList = RecruiterDao.getJobsByRecruiterId(recruiterId);

				System.out.println("✅ Jobs found: " + jobList.size()); // Debug log

				request.setAttribute("jobList", jobList);
				request.getRequestDispatcher("RecruiterJobPosted.jsp").forward(request, response);
			} else {
				response.sendRedirect("RecruiterLogin.jsp");
			}
		case "viewJob":
			int jobIdToView = Integer.parseInt(request.getParameter("jobId"));
			JobPosted job = dao.getJobById(jobIdToView);
			if (job != null) {
				request.setAttribute("job", job);
				request.getRequestDispatcher("viewJob.jsp").forward(request, response);
			} else {
				response.sendRedirect("RecruiterJobPosted.jsp?error=notfound");
			}
			break;

		case "deleteJob":
			int jobIdToDelete = Integer.parseInt(request.getParameter("jobId"));
			boolean deleted = dao.deleteJob(jobIdToDelete);
			if (deleted) {
				response.sendRedirect("RecruiterJobPosted.jsp?message=deleted");
			} else {
				response.sendRedirect("RecruiterJobPosted.jsp?error=failed");
			}
			break;

		default:
			response.sendError(HttpServletResponse.SC_NOT_FOUND, "Action not supported.");
		}
	}

	private void loadRecruiterDashboard(HttpServletRequest request, HttpServletResponse response, HttpSession session)
			throws ServletException, IOException {
		RecruiterRegister recruiter = (RecruiterRegister) session.getAttribute("recruiter");
		if (recruiter == null) {
			response.sendRedirect(request.getContextPath() + "/Recruiter_Login.jsp");
			return;
		}

		int recruiterId = recruiter.getRecruiterId();

		List<JobPosted> jobList = RecruiterDao.getJobsByRecruiterId(recruiterId);
		List<RecruiterPost> postList = new RecruiterDao().getAllPostsByRecruiter(recruiterId);

		request.setAttribute("jobList", jobList);
		request.setAttribute("postList", postList);

		RequestDispatcher dispatcher = request.getRequestDispatcher("/recruiter_dashboard.jsp");
		dispatcher.forward(request, response);
	}

}
