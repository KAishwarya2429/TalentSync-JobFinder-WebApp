package talentsync.entities;

public class User {
	private int user_id;
	private String name;
	private String email;
	private String password;
	private int role_id;
	private String created_at;
	public User() {
		super();
		// TODO Auto-generated constructor stub
	}
	public User(int user_id, String name, String email, String password, int role_id, String created_at) {
		super();
		this.user_id = user_id;
		this.name = name;
		this.email = email;
		this.password = password;
		this.role_id = role_id;
		this.created_at = created_at;
	}
	public User(String name, String email, String password, int role_id, String created_at) {
		super();
		this.name = name;
		this.email = email;
		this.password = password;
		this.role_id = role_id;
		this.created_at = created_at;
	}
	public int getUser_id() {
		return user_id;
	}
	public void setUser_id(int user_id) {
		this.user_id = user_id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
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
	public int getRole_id() {
		return role_id;
	}
	public void setRole_id(int role_id) {
		this.role_id = role_id;
	}
	public String getCreated_at() {
		return created_at;
	}
	public void setCreated_at(String created_at) {
		this.created_at = created_at;
	}
	@Override
	public String toString() {
		return "User [user_id=" + user_id + ", name=" + name + ", email=" + email + ", password=" + password
				+ ", role_id=" + role_id + ", created_at=" + created_at + "]";
	}
}
