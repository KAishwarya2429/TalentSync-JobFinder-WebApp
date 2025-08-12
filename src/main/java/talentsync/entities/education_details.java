package talentsync.entities;

import java.math.BigDecimal;

public class education_details {
	private int edu_id;
	private int user_id;
	private String degree;
	private String institution;
	private int year_of_passing;
	private BigDecimal percentage;

	public education_details() {
		super();
	}

	public education_details(int edu_id, int user_id, String degree, String institution, int year_of_passing,
			BigDecimal percentage) {
		super();
		this.edu_id = edu_id;
		this.user_id = user_id;
		this.degree = degree;
		this.institution = institution;
		this.year_of_passing = year_of_passing;
		this.percentage = percentage;
	}

	public education_details(int user_id, String degree, String institution, int year_of_passing,
			BigDecimal percentage) {
		super();
		this.user_id = user_id;
		this.degree = degree;
		this.institution = institution;
		this.year_of_passing = year_of_passing;
		this.percentage = percentage;
	}

	public int getEdu_id() {
		return edu_id;
	}

	public void setEdu_id(int edu_id) {
		this.edu_id = edu_id;
	}

	public int getUser_id() {
		return user_id;
	}

	public void setUser_id(int user_id) {
		this.user_id = user_id;
	}

	public String getDegree() {
		return degree;
	}

	public void setDegree(String degree) {
		this.degree = degree;
	}

	public String getInstitution() {
		return institution;
	}

	public void setInstitution(String institution) {
		this.institution = institution;
	}

	public int getYear_of_passing() {
		return year_of_passing;
	}

	public void setYear_of_passing(int year_of_passing) {
		this.year_of_passing = year_of_passing;
	}

	public BigDecimal getPercentage() {
		return percentage;
	}

	public void setPercentage(BigDecimal percentage) {
		this.percentage = percentage;
	}

	@Override
	public String toString() {
		return "education_detail [edu_id=" + edu_id + ", user_id=" + user_id + ", degree=" + degree + ", institution="
				+ institution + ", year_of_passing=" + year_of_passing + ", percentage=" + percentage + "]";
	}
}
