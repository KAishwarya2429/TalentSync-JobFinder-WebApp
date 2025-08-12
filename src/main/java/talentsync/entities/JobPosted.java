package talentsync.entities;

import java.sql.Timestamp;

public class JobPosted {
	private int jobId;
	private int recruiterId;
	private String jobTitle;
	private String companyTitle;
	private String location;
	private String jobType;
	private String salary;
	private String requiredExperience;
	private String jobDescription;
	private Timestamp createdAt;

	public JobPosted() {
		super();
		// TODO Auto-generated constructor stub
	}

	public JobPosted(int jobId, int recruiterId, String jobTitle, String companyTitle, String location, String jobType,
			String salary, String requiredExperience, String jobDescription, Timestamp createdAt) {
		super();
		this.jobId = jobId;
		this.recruiterId = recruiterId;
		this.jobTitle = jobTitle;
		this.companyTitle = companyTitle;
		this.location = location;
		this.jobType = jobType;
		this.salary = salary;
		this.requiredExperience = requiredExperience;
		this.jobDescription = jobDescription;
		this.createdAt = createdAt;
	}

	public JobPosted(int recruiterId, String jobTitle, String companyTitle, String location, String jobType,
			String salary, String requiredExperience, String jobDescription, Timestamp createdAt) {
		super();
		this.recruiterId = recruiterId;
		this.jobTitle = jobTitle;
		this.companyTitle = companyTitle;
		this.location = location;
		this.jobType = jobType;
		this.salary = salary;
		this.requiredExperience = requiredExperience;
		this.jobDescription = jobDescription;
		this.createdAt = createdAt;
	}

	public int getJobId() {
		return jobId;
	}

	public void setJobId(int jobId) {
		this.jobId = jobId;
	}

	public int getRecruiterId() {
		return recruiterId;
	}

	public void setRecruiterId(int recruiterId) {
		this.recruiterId = recruiterId;
	}

	public String getJobTitle() {
		return jobTitle;
	}

	public void setJobTitle(String jobTitle) {
		this.jobTitle = jobTitle;
	}

	public String getCompanyTitle() {
		return companyTitle;
	}

	public void setCompanyTitle(String companyTitle) {
		this.companyTitle = companyTitle;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}

	public String getJobType() {
		return jobType;
	}

	public void setJobType(String jobType) {
		this.jobType = jobType;
	}

	public String getSalary() {
		return salary;
	}

	public void setSalary(String salary) {
		this.salary = salary;
	}

	public String getRequiredExperience() {
		return requiredExperience;
	}

	public void setRequiredExperience(String requiredExperience) {
		this.requiredExperience = requiredExperience;
	}

	public String getJobDescription() {
		return jobDescription;
	}

	public void setJobDescription(String jobDescription) {
		this.jobDescription = jobDescription;
	}

	public Timestamp getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}

	@Override
	public String toString() {
		return "JobPosted [jobId=" + jobId + ", recruiterId=" + recruiterId + ", jobTitle=" + jobTitle
				+ ", companyTitle=" + companyTitle + ", location=" + location + ", jobType=" + jobType + ", salary="
				+ salary + ", requiredExperience=" + requiredExperience + ", jobDescription=" + jobDescription
				+ ", createdAt=" + createdAt + "]";
	}
}