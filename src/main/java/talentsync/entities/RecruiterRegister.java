package talentsync.entities;

import java.sql.Timestamp;

public class RecruiterRegister {
	private int recruiterId;
	private String fullname;
	private String email;
	private String password;
	private String role;
	private Timestamp createdAt;

	public RecruiterRegister() {
		super();
		// TODO Auto-generated constructor stub
	}

	public RecruiterRegister(int recruiterId, String fullname, String email, String password, String role,
			Timestamp createdAt) {
		super();
		this.recruiterId = recruiterId;
		this.fullname = fullname;
		this.email = email;
		this.password = password;
		this.role = role;
		this.createdAt = createdAt;
	}

	public RecruiterRegister(String fullname, String email, String password, String role, Timestamp createdAt) {
		super();
		this.fullname = fullname;
		this.email = email;
		this.password = password;
		this.role = role;
		this.createdAt = createdAt;
	}

	public int getRecruiterId() {
		return recruiterId;
	}

	public void setRecruiterId(int recruiterId) {
		this.recruiterId = recruiterId;
	}

	public String getFullname() {
		return fullname;
	}

	public void setFullname(String fullname) {
		this.fullname = fullname;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public Timestamp getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}

	@Override
	public String toString() {
		return "RecruiterRegister [recruiterId=" + recruiterId + ", fullname=" + fullname + ", email=" + email
				+ ", password=" + password + ", role=" + role + ", createdAt=" + createdAt + "]";
	}
}
