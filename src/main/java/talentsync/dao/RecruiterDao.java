package talentsync.dao;

import talentsync.connectionprovider.*;

import talentsync.entities.*;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RecruiterDao {

	// Register a new recruiter
	public static boolean registerRecruiter(RecruiterRegister recruiter) {
		String sql = "INSERT INTO recruiter_register (fullname, email, password, role) VALUES (?, ?, ?, ?)";

		try (Connection con = ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, recruiter.getFullname());
			ps.setString(2, recruiter.getEmail());
			ps.setString(3, recruiter.getPassword()); // Ideally, hash this before saving
			ps.setString(4, recruiter.getRole());

			int rows = ps.executeUpdate();
			return rows > 0;

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	public static RecruiterRegister login(String email, String password) {
		String sql = "SELECT * FROM recruiter_register WHERE email = ?";

		try (Connection con = ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, email);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				String storedPassword = rs.getString("password");

				// Compare input password with stored password
				if (password.equals(storedPassword)) {
					RecruiterRegister recruiter = new RecruiterRegister();
					recruiter.setRecruiterId(rs.getInt("recruiter_id"));
					recruiter.setFullname(rs.getString("fullname"));
					recruiter.setEmail(rs.getString("email"));
					recruiter.setPassword(storedPassword);
					recruiter.setRole(rs.getString("role"));
					recruiter.setCreatedAt(rs.getTimestamp("created_at"));
					return recruiter;
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}

	// Check if an email already exists in the database
	public static boolean emailExists(String email) {
		String sql = "SELECT recruiter_id FROM recruiter_register WHERE email = ?";

		try (Connection con =ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, email);

			ResultSet rs = ps.executeQuery();

			return rs.next(); // true if email found, false otherwise

		} catch (SQLException e) {
			e.printStackTrace();
			return true; // Return true to prevent duplicate registrations if error occurs
		}
	}

	// Optional: Get recruiter details by email (if you want to separate login
	// logic)
	public static RecruiterRegister getRecruiterByEmail(String email) {
		String sql = "SELECT * FROM recruiter_register WHERE email = ?";

		try (Connection con = ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, email);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				RecruiterRegister recruiter = new RecruiterRegister();
				recruiter.setRecruiterId(rs.getInt("recruiter_id"));
				recruiter.setFullname(rs.getString("fullname"));
				recruiter.setEmail(rs.getString("email"));
				recruiter.setPassword(rs.getString("password"));
				recruiter.setRole(rs.getString("role"));
				recruiter.setCreatedAt(rs.getTimestamp("created_at"));
				return recruiter;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
	}

	// Insert a new job post
	public static boolean addJob(JobPosted job) {
		String sql = "INSERT INTO job_posted (recruiter_id, job_title, company_title, location, job_type, salary, required_experience, job_description) "
				+ "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

		try (Connection con = ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, job.getRecruiterId());
			ps.setString(2, job.getJobTitle());
			ps.setString(3, job.getCompanyTitle());
			ps.setString(4, job.getLocation());
			ps.setString(5, job.getJobType());
			ps.setString(6, job.getSalary());
			ps.setString(7, job.getRequiredExperience());
			ps.setString(8, job.getJobDescription());

			int rows = ps.executeUpdate();
			return rows > 0;

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	// Get list of jobs posted by a recruiter
	public static List<JobPosted> getJobsByRecruiterId(int recruiterId) {
		List<JobPosted> jobs = new ArrayList<>();
		String sql = "SELECT * FROM job_posted WHERE recruiter_id = ? ORDER BY created_at DESC";

		try (Connection con = ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, recruiterId);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				JobPosted job = new JobPosted();
				job.setJobId(rs.getInt("job_id"));
				job.setRecruiterId(rs.getInt("recruiter_id"));
				job.setJobTitle(rs.getString("job_title"));
				job.setCompanyTitle(rs.getString("company_title"));
				job.setLocation(rs.getString("location"));
				job.setJobType(rs.getString("job_type"));
				job.setSalary(rs.getString("salary"));
				job.setRequiredExperience(rs.getString("required_experience"));
				job.setJobDescription(rs.getString("job_description"));
				job.setCreatedAt(rs.getTimestamp("created_at"));

				jobs.add(job);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return jobs;
	}

	// Get job post by job ID
	public static JobPosted getJobById(int jobId) {
		String sql = "SELECT * FROM job_posted WHERE job_id = ?";

		try (Connection con = ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, jobId);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				JobPosted job = new JobPosted();
				job.setJobId(rs.getInt("job_id"));
				job.setRecruiterId(rs.getInt("recruiter_id"));
				job.setJobTitle(rs.getString("job_title"));
				job.setCompanyTitle(rs.getString("company_title"));
				job.setLocation(rs.getString("location"));
				job.setJobType(rs.getString("job_type"));
				job.setSalary(rs.getString("salary"));
				job.setRequiredExperience(rs.getString("required_experience"));
				job.setJobDescription(rs.getString("job_description"));
				job.setCreatedAt(rs.getTimestamp("created_at"));

				return job;
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return null;
	}

	// Update a job post
	public static boolean updateJob(JobPosted job) {
		String sql = "UPDATE job_posted SET job_title = ?, company_title = ?, location = ?, job_type = ?, salary = ?, required_experience = ?, job_description = ? WHERE job_id = ?";

		try (Connection con = ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, job.getJobTitle());
			ps.setString(2, job.getCompanyTitle());
			ps.setString(3, job.getLocation());
			ps.setString(4, job.getJobType());
			ps.setString(5, job.getSalary());
			ps.setString(6, job.getRequiredExperience());
			ps.setString(7, job.getJobDescription());
			ps.setInt(8, job.getJobId());

			int rows = ps.executeUpdate();
			return rows > 0;

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	// Delete a job post
	public static boolean deleteJob(int jobId) {
		String sql = "DELETE FROM job_posted WHERE job_id = ?";

		try (Connection con = ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, jobId);

			int rows = ps.executeUpdate();
			return rows > 0;

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	public boolean insertCandidate(Candidate candidate) {
	    String sql = "INSERT INTO candidates (recruiter_id, candidate_name, email, applied_for, resume, action, applied_at) VALUES (?, ?, ?, ?, ?, ?, ?)";
	    
	    try (Connection conn = ConnectionProvider.getConnection();
	         PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

	        pstmt.setInt(1, candidate.getRecruiterId());
	        pstmt.setString(2, candidate.getCandidateName());
	        pstmt.setString(3, candidate.getEmail());
	        pstmt.setString(4, candidate.getAppliedFor());
	        pstmt.setString(5, candidate.getResume());
	        pstmt.setString(6, candidate.getAction());
	        pstmt.setTimestamp(7, candidate.getAppliedAt());

	        int affectedRows = pstmt.executeUpdate();
	        if (affectedRows == 0) {
	            return false;
	        }

	        try (ResultSet generatedKeys = pstmt.getGeneratedKeys()) {
	            if (generatedKeys.next()) {
	                candidate.setCandidateId(generatedKeys.getInt(1));
	            }
	        }

	        return true;

	    } catch (SQLException e) {
	        e.printStackTrace(); // You may replace this with a logger for production
	        return false;
	    }
	    
	}
	// Insert new RecruiterProfile
    public boolean insertRecruiterProfile(RecruiterProfile profile) throws SQLException {
        String sql = "INSERT INTO recruiter_profile (recruiter_id, firstname, lastname, phone_number, company_name, designation, address, profile_description, linkedin_profile, resume) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = ConnectionProvider.getConnection();
        		PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, profile.getRecruiterId());
            ps.setString(2, profile.getFirstName());
            ps.setString(3, profile.getLastName());
            ps.setString(4, profile.getPhoneNumber());
            ps.setString(5, profile.getCompanyName());
            ps.setString(6, profile.getDesignation());
            ps.setString(7, profile.getAddress());
            ps.setString(8, profile.getProfileDescription());
            ps.setString(9, profile.getLinkedinProfile());
            ps.setString(10, profile.getResume());

            int rowsInserted = ps.executeUpdate();
            return rowsInserted > 0;
        }
    }

    // Update existing RecruiterProfile by profileId
    public boolean updateRecruiterProfile(RecruiterProfile profile) throws SQLException {
        String sql = "UPDATE recruiter_profile SET recruiter_id=?, firstname=?, lastname=?, phone_number=?, company_name=?, designation=?, address=?, profile_description=?, linkedin_profile=?, resume=? " +
                     "WHERE profile_id=?";
        try (Connection conn = ConnectionProvider.getConnection();
        		PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, profile.getRecruiterId());
            ps.setString(2, profile.getFirstName());
            ps.setString(3, profile.getLastName());
            ps.setString(4, profile.getPhoneNumber());
            ps.setString(5, profile.getCompanyName());
            ps.setString(6, profile.getDesignation());
            ps.setString(7, profile.getAddress());
            ps.setString(8, profile.getProfileDescription());
            ps.setString(9, profile.getLinkedinProfile());
            ps.setString(10, profile.getResume());
            ps.setInt(11, profile.getProfileId());

            int rowsUpdated = ps.executeUpdate();
            return rowsUpdated > 0;
        }
    }

    // Delete RecruiterProfile by profileId
    public boolean deleteRecruiterProfile(int profileId) throws SQLException {
        String sql = "DELETE FROM recruiter_profile WHERE profile_id = ?";
        try (Connection conn = ConnectionProvider.getConnection();
        		PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, profileId);
            int rowsDeleted = ps.executeUpdate();
            return rowsDeleted > 0;
        }
    }

    // Select RecruiterProfile by profileId
    public RecruiterProfile getRecruiterProfileById(int profileId) throws SQLException {
        String sql = "SELECT * FROM recruiter_profile WHERE profile_id = ?";
        try (Connection conn = ConnectionProvider.getConnection();
        		PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, profileId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToRecruiterProfile(rs);
                }
            }
        }
        return null;
    }

//    // Select all RecruiterProfiles
//    public List<RecruiterProfile> getAllRecruiterProfiles() throws SQLException {
//        List<RecruiterProfile> profiles = new ArrayList<>();
//        String sql = "SELECT * FROM recruiter_profile";
//        try (Statement stmt = conn.createStatement();
//             ResultSet rs = stmt.executeQuery(sql)) {
//            while (rs.next()) {
//                profiles.add(mapResultSetToRecruiterProfile(rs));
//            }
//        }
//        return profiles;
//    }

    // Helper method to map ResultSet to RecruiterProfile entity
    private RecruiterProfile mapResultSetToRecruiterProfile(ResultSet rs) throws SQLException {
        RecruiterProfile profile = new RecruiterProfile();
        profile.setProfileId(rs.getInt("profile_id"));
        profile.setRecruiterId(rs.getInt("recruiter_id"));
        profile.setFirstName(rs.getString("firstname"));
        profile.setLastName(rs.getString("lastname"));
        profile.setPhoneNumber(rs.getString("phone_number"));
        profile.setCompanyName(rs.getString("company_name"));
        profile.setDesignation(rs.getString("designation"));
        profile.setAddress(rs.getString("address"));
        profile.setProfileDescription(rs.getString("profile_description"));
        profile.setLinkedinProfile(rs.getString("linkedin_profile"));
        profile.setResume(rs.getString("resume"));
        return profile;
    }
    public List<RecruiterProfile> getAllRecruiterProfiles() {
        List<RecruiterProfile> list = new ArrayList<>();
        String sql = "SELECT * FROM recruiter_profile";

        try (Connection conn = ConnectionProvider.getConnection();
        		PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                RecruiterProfile profile = new RecruiterProfile();
                profile.setProfileId(rs.getInt("profile_id"));
                profile.setRecruiterId(rs.getInt("recruiter_id"));
                profile.setFirstName(rs.getString("firstname"));
                profile.setLastName(rs.getString("lastname"));
                profile.setPhoneNumber(rs.getString("phone_number"));
                profile.setCompanyName(rs.getString("company_name"));
                profile.setDesignation(rs.getString("designation"));
                profile.setAddress(rs.getString("address"));
                profile.setProfileDescription(rs.getString("profile_description"));
                profile.setLinkedinProfile(rs.getString("linkedin_profile"));
                profile.setResume(rs.getString("resume"));

                list.add(profile);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
    
    public boolean savePost(RecruiterPost post) {
        boolean success = false;
        String sql = "INSERT INTO recruiter_post (recruiter_id, content, image_path, created_at) VALUES (?, ?, ?, ?)";

        try (Connection conn = ConnectionProvider.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, post.getRecruiterId());
            ps.setString(2, post.getContent());
            ps.setString(3, post.getImagePath()); // null or filename
            ps.setTimestamp(4, post.getCreatedAt());

            int rows = ps.executeUpdate();
            if (rows > 0) {
                success = true;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return success;
    }


    public List<RecruiterPost> getAllPostsByRecruiter(int recruiterId) {
        List<RecruiterPost> posts = new ArrayList<>();
        String sql = "SELECT * FROM recruiter_post WHERE recruiter_id = ? ORDER BY created_at DESC";

        try (Connection conn = ConnectionProvider.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, recruiterId); // ✅ Set the parameter before executing
            ResultSet rs = ps.executeQuery(); // ✅ Then execute the query

            while (rs.next()) {
                RecruiterPost post = new RecruiterPost();
                post.setId(rs.getInt("id"));
                post.setRecruiterId(rs.getInt("recruiter_id"));
                post.setContent(rs.getString("content"));
                post.setImagePath(rs.getString("image_path"));
                post.setCreatedAt(rs.getTimestamp("created_at"));
                posts.add(post);
            }
        } catch (Exception e) {
            e.printStackTrace(); // 🔍 Show if anything goes wrong
        }
        return posts;
    }
    public static boolean scheduleInterview(InterviewSchedule schedule) {
        boolean success = false;

        String sql = "INSERT INTO interview_schedule (candidate_id, interview_id, candidate_name, applied_for, date, time, status) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = ConnectionProvider.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, schedule.getCandidateId());
            ps.setInt(2, schedule.getInterviewId());
            ps.setString(3, schedule.getCandidateName());
            ps.setString(4, schedule.getAppliedFor());

            // Corrected: use correct variable and correct index
            ps.setDate(5, java.sql.Date.valueOf(schedule.getDate()));
            ps.setTime(6, java.sql.Time.valueOf(schedule.getTime()));

            ps.setString(7, schedule.getStatus());
            
            System.out.println("Scheduling Interview for: " + schedule.getCandidateName());

            int rows = ps.executeUpdate();
            if (rows > 0) {
                success = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return success;
    }
    public boolean saveMessage(Message msg) {
        String sql = "INSERT INTO message (name, email, subject, message) VALUES (?, ?, ?, ?)";

        try (Connection conn = ConnectionProvider.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, msg.getName());
            ps.setString(2, msg.getEmail());
            ps.setString(3, msg.getSubject());
            ps.setString(4, msg.getMessage());

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

}