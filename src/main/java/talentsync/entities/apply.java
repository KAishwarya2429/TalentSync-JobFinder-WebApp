package talentsync.entities;

public class apply {

	private String fullname;
	private String email;
	private String resume;

	public apply() {
		super();
		// TODO Auto-generated constructor stub
	}

	public apply(String fullname, String email, String resume) {
		super();
		this.fullname = fullname;
		this.email = email;
		this.resume = resume;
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

	public String getResume() {
		return resume;
	}

	public void setResume(String resume) {
		this.resume = resume;
	}

	@Override
	public String toString() {
		return "apply [fullname=" + fullname + ", email=" + email + ", resume=" + resume + "]";
	}
}
