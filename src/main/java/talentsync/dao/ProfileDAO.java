package talentsync.dao;

import talentsync.entities.*;
import java.sql.*;
import talentsync.connectionprovider.*;

public class ProfileDAO {

	public static boolean saveProfile(Profile profile) {
	    boolean isSaved = false;

	    String checkSql = "SELECT COUNT(*) FROM userprofiles WHERE user_id = ?";
	    String insertSql = "INSERT INTO userprofiles (user_id, first_name, last_name, email, phone, address, education, work_experience, skills, resume, profile_picture, about) "
	                     + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
	    String updateSql = "UPDATE userprofiles SET first_name=?, last_name=?, email=?, phone=?, address=?, education=?, work_experience=?, skills=?, resume=?, profile_picture=?, about=? WHERE user_id=?";

	    try (Connection con = ConnectionProvider.getConnection();
	         PreparedStatement checkStmt = con.prepareStatement(checkSql)) {

	        // Check if profile exists for this user
	        checkStmt.setInt(1, profile.getUserId());
	        ResultSet rs = checkStmt.executeQuery();
	        rs.next();
	        int count = rs.getInt(1);
	        rs.close();

	        if (count > 0) {
	            // Profile exists, do UPDATE
	            try (PreparedStatement updateStmt = con.prepareStatement(updateSql)) {
	                updateStmt.setString(1, profile.getFirstName());
	                updateStmt.setString(2, profile.getLastName());
	                updateStmt.setString(3, profile.getEmail());
	                updateStmt.setString(4, profile.getPhone());
	                updateStmt.setString(5, profile.getAddress());
	                updateStmt.setString(6, profile.getEducation());
	                updateStmt.setString(7, profile.getWorkExperience());
	                updateStmt.setString(8, profile.getSkills());
	                updateStmt.setString(9, profile.getResume());
	                updateStmt.setString(10, profile.getProfilePicture());
	                updateStmt.setString(11, profile.getAbout());
	                updateStmt.setInt(12, profile.getUserId());

	                isSaved = updateStmt.executeUpdate() > 0;
	            }
	        } else {
	            // Profile does not exist, do INSERT
	            try (PreparedStatement insertStmt = con.prepareStatement(insertSql)) {
	                insertStmt.setInt(1, profile.getUserId());
	                insertStmt.setString(2, profile.getFirstName());
	                insertStmt.setString(3, profile.getLastName());
	                insertStmt.setString(4, profile.getEmail());
	                insertStmt.setString(5, profile.getPhone());
	                insertStmt.setString(6, profile.getAddress());
	                insertStmt.setString(7, profile.getEducation());
	                insertStmt.setString(8, profile.getWorkExperience());
	                insertStmt.setString(9, profile.getSkills());
	                insertStmt.setString(10, profile.getResume());
	                insertStmt.setString(11, profile.getProfilePicture());
	                insertStmt.setString(12, profile.getAbout());

	                isSaved = insertStmt.executeUpdate() > 0;
	            }
	        }

	    } catch (SQLException e) {
	        System.err.println("SQL Error while saving profile: " + e.getMessage());
	        e.printStackTrace();
	    }

	    return isSaved;
	}

	// Update existing profile by userId
	public static boolean updateProfile(Profile profile) {
		boolean isUpdated = false;

		String sql = "UPDATE userprofiles SET "
		           + "first_name = ?, "
		           + "last_name = ?, "
		           + "email = ?, "
		           + "phone = ?, "
		           + "address = ?, "
		           + "education = ?, "
		           + "work_experience = ?, "
		           + "skills = ?, "
		           + "resume = ?, "
		           + "profile_picture = ?, "
		           + "about = ? "
		           + "WHERE user_id = ?";

		try (Connection con = ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, profile.getFirstName());
			ps.setString(2, profile.getLastName());
			ps.setString(3, profile.getEmail());
			ps.setString(4, profile.getPhone());
			ps.setString(5, profile.getAddress());
			ps.setString(6, profile.getEducation());
			ps.setString(7, profile.getWorkExperience());
			ps.setString(8, profile.getSkills());
			ps.setString(9, profile.getResume());
			ps.setString(10, profile.getProfilePicture());
			ps.setString(11, profile.getAbout());
			ps.setInt(12, profile.getUserId());

			isUpdated = ps.executeUpdate() > 0;

		} catch (SQLException e) {
			System.err.println("SQL Error while updating profile: " + e.getMessage());
			e.printStackTrace();
		}

		return isUpdated;
	}

	// Fetch profile by userId
	public static Profile getProfileByUserId(int userId) {
		Profile profile = null;

		String sql = "SELECT * FROM userprofiles WHERE userId = ?";

		try (Connection con = ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, userId);

			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					profile = new Profile();

					profile.setUserId(rs.getInt("userId"));
					profile.setFirstName(rs.getString("firstName"));
					profile.setLastName(rs.getString("lastName"));
					profile.setEmail(rs.getString("email"));
					profile.setPhone(rs.getString("phone"));
					profile.setAddress(rs.getString("address"));
					profile.setEducation(rs.getString("education"));
					profile.setWorkExperience(rs.getString("workExperience"));
					profile.setSkills(rs.getString("skills"));
					profile.setResume(rs.getString("resume"));
					profile.setProfilePicture(rs.getString("profilePicture"));
					profile.setAbout(rs.getString("about"));
				}
			}

		} catch (SQLException e) {
			System.err.println("SQL Error while fetching profile: " + e.getMessage());
			e.printStackTrace();
		}

		return profile;
	}

	// Delete profile by userId
	public static boolean deleteProfile(int userId) {
		boolean isDeleted = false;

		String sql = "DELETE FROM userprofiles WHERE userId = ?";

		try (Connection con = ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, userId);

			isDeleted = ps.executeUpdate() > 0;

		} catch (SQLException e) {
			System.err.println("SQL Error while deleting profile: " + e.getMessage());
			e.printStackTrace();
		}

		return isDeleted;
	}
	public boolean emailExists(String email) throws SQLException {
	    String sql = "SELECT 1 FROM userprofiles WHERE email = ?";
	    try (Connection con = ConnectionProvider.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
	        ps.setString(1, email);
	        try (ResultSet rs = ps.executeQuery()) {
	            return rs.next(); // true if email exists
	        }
	    }
	}

}
