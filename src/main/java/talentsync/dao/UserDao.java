package talentsync.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import talentsync.entities.apply;
import talentsync.entities.education_details;
import talentsync.entities.certificate;
import talentsync.entities.ContactMessage;
import talentsync.connectionprovider.ConnectionProvider;
import talentsync.entities.User;
import talentsync.entities.UserRole;

public class UserDao {
    private Connection conn;

    public UserDao() {
        try {
            this.conn = ConnectionProvider.getConnection();
            if (this.conn == null) {
                System.err.println("Failed to get DB connection");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            this.conn = null;
        }
    }

    public UserDao(Connection conn) {
        this.conn = conn;
    }

    public int registerUser(User user) {
        if (conn == null) {
            System.err.println("Database connection is null, cannot register user.");
            return 0;
        }

        int rowsAffected = 0;
        try {
            String sql = "INSERT INTO users (name, email, password, role_id, created_at) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setInt(4, user.getRole_id());
            ps.setTimestamp(5, new Timestamp(System.currentTimeMillis()));

            rowsAffected = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rowsAffected;
    }

    public int addRole(UserRole role) {
        if (conn == null) {
            System.err.println("Database connection is null, cannot add role.");
            return 0;
        }

        int result = 0;
        String sql = "INSERT INTO user_roles (role_id, role_name) VALUES (?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, role.getRole_id());
            ps.setString(2, role.getRole_name());
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }
    public int deleteRole(int role_id) {
        int result = 0;
        String sql = "DELETE FROM user_roles WHERE role_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, role_id);
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }
    public int updateRole(UserRole role) {
        int result = 0;
        String sql = "UPDATE user_roles SET role_name = ? WHERE role_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, role.getRole_name());
            ps.setInt(2, role.getRole_id());
            result = ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }
 // Login: fetch user by email, then check plain password directly (consider hashing in future)
    public User getByUserLogin(String email, String password) {
        User user = null;
        ResultSet rs = null;
        PreparedStatement ps = null;

        try {
            String sql = "SELECT * FROM users WHERE email = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            rs = ps.executeQuery();

            if (rs.next()) {
                String storedPassword = rs.getString("password");

                // Direct comparison of plain passwords (consider hashing & salting)
                if (password.equals(storedPassword)) {
                    user = new User();
                    user.setUser_id(rs.getInt("user_id"));          // Adjust field name
                    user.setName(rs.getString("name"));             // Adjust field name if "fullname" not present
                    user.setEmail(rs.getString("email"));
                    user.setPassword(storedPassword);
                    user.setRole_id(rs.getInt("role_id"));          // Assuming role_id is int in DB
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return user;
    }

    // Get user by email (used during session or forgot-password)
    public User getUserByEmail(String email) {
        User user = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            String sql = "SELECT user_id, name, email, password, role_id FROM users WHERE email=?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            rs = ps.executeQuery();

            if (rs.next()) {
                user = new User();
                user.setUser_id(rs.getInt("user_id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                user.setRole_id(rs.getInt("role_id"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return user;
    }

    // Update password DAO logic (consider hashing the password before saving)
    public int updatePassword(String email, String newPassword) {
        int rows = 0;
        PreparedStatement ps = null;
        try {
            String sql = "UPDATE users SET password = ? WHERE email = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, newPassword); // Hash here if implemented
            ps.setString(2, email);
            rows = ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (ps != null) ps.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return rows;
    }

	// contact messages logic
	public boolean saveContactMessage(ContactMessage contact) {
		boolean success = false;
		try {
			String sql = "INSERT INTO contact_messages (name, email, message) VALUES (?, ?, ?)";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, contact.getName());
			ps.setString(2, contact.getEmail());
			ps.setString(3, contact.getMessage());

			int rows = ps.executeUpdate();
			if (rows > 0)
				success = true;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return success;
	}
	
	// For saving a certificate entry
		public boolean saveCertificate(certificate cert) {
			String query = "INSERT INTO certificate (profile_id, certificate, duration, certificatelink) VALUES (?, ?, ?, ?)";
			try (Connection conn = ConnectionProvider.getConnection();
					PreparedStatement ps = conn.prepareStatement(query)) {

				if (conn == null) {
					System.err.println("Connection is null. Check database connectivity.");
					return false;
				}

				ps.setInt(1, cert.getProfileId());
				ps.setString(2, cert.getCertificate());
				ps.setString(3, cert.getDuration());
				ps.setString(4, cert.getCertificateLink());

				int rows = ps.executeUpdate();
				return rows > 0;

			} catch (SQLException e) {
				System.err.println("Error while saving certificate: " + e.getMessage());
				e.printStackTrace();
			}

			return false;
		}
		public boolean saveEducationDetails(education_details education) {
			Connection connection = null;
			PreparedStatement preparedStatement = null;

			try {
				connection = ConnectionProvider.getConnection();

				String query = "INSERT INTO education_detail (user_id, degree, institution, year_of_passing, percentage) VALUES (?, ?, ?, ?, ?)";
				preparedStatement = connection.prepareStatement(query);

				preparedStatement.setInt(1, education.getUser_id());
				preparedStatement.setString(2, education.getDegree());
				preparedStatement.setString(3, education.getInstitution());
				preparedStatement.setInt(4, education.getYear_of_passing());
				preparedStatement.setBigDecimal(5, education.getPercentage());

				int rowsAffected = preparedStatement.executeUpdate();

				// return true if insert was successful
				return rowsAffected > 0;

			} catch (SQLException e) {
				e.printStackTrace();
				return false;
			} finally {
				try {
					if (preparedStatement != null)
						preparedStatement.close();
					if (connection != null)
						connection.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
		}
		// apply for job
		public boolean applyJob(apply aply) {
			String query = "INSERT INTO apply (fullname, email, resume) VALUES (?, ?, ?)";
			try (Connection conn = ConnectionProvider.getConnection();
					PreparedStatement ps = conn.prepareStatement(query)) {

				ps.setString(1, aply.getFullname());
				ps.setString(2, aply.getEmail());
				ps.setString(3, aply.getResume()); // This should be the file path or filename

				int rowsInserted = ps.executeUpdate();
				return rowsInserted > 0;
			} catch (SQLException e) {
				System.err.println("Error saving application: " + e.getMessage());
				e.printStackTrace();
			}
			return false;
		}


    // ... rest of the methods with similar conn null check at start ...

}
