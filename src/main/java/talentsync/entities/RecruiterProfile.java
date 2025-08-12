package talentsync.entities;

public class RecruiterProfile {
	private int profileId;
	private int recruiterId;
	private String firstName;
	private String lastName;
	private String phoneNumber;
	private String companyName;
	private String designation;
	private String address;
	private String profileDescription;
	private String linkedinProfile;
	private String resume;

	public RecruiterProfile() {
		super();
		// TODO Auto-generated constructor stub
	}

	public RecruiterProfile(int profileId, int recruiterId, String firstName, String lastName, String phoneNumber,
			String companyName, String designation, String address, String profileDescription, String linkedinProfile,
			String resume) {
		super();
		this.profileId = profileId;
		this.recruiterId = recruiterId;
		this.firstName = firstName;
		this.lastName = lastName;
		this.phoneNumber = phoneNumber;
		this.companyName = companyName;
		this.designation = designation;
		this.address = address;
		this.profileDescription = profileDescription;
		this.linkedinProfile = linkedinProfile;
		this.resume = resume;
	}

	public RecruiterProfile(int recruiterId, String firstName, String lastName, String phoneNumber, String companyName,
			String designation, String address, String profileDescription, String linkedinProfile, String resume) {
		super();
		this.recruiterId = recruiterId;
		this.firstName = firstName;
		this.lastName = lastName;
		this.phoneNumber = phoneNumber;
		this.companyName = companyName;
		this.designation = designation;
		this.address = address;
		this.profileDescription = profileDescription;
		this.linkedinProfile = linkedinProfile;
		this.resume = resume;
	}

	public int getProfileId() {
		return profileId;
	}

	public void setProfileId(int profileId) {
		this.profileId = profileId;
	}

	public int getRecruiterId() {
		return recruiterId;
	}

	public void setRecruiterId(int recruiterId) {
		this.recruiterId = recruiterId;
	}

	public String getFirstName() {
		return firstName;
	}

	public void setFirstName(String firstName) {
		this.firstName = firstName;
	}

	public String getLastName() {
		return lastName;
	}

	public void setLastName(String lastName) {
		this.lastName = lastName;
	}

	public String getPhoneNumber() {
		return phoneNumber;
	}

	public void setPhoneNumber(String phoneNumber) {
		this.phoneNumber = phoneNumber;
	}

	public String getCompanyName() {
		return companyName;
	}

	public void setCompanyName(String companyName) {
		this.companyName = companyName;
	}

	public String getDesignation() {
		return designation;
	}

	public void setDesignation(String designation) {
		this.designation = designation;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getProfileDescription() {
		return profileDescription;
	}

	public void setProfileDescription(String profileDescription) {
		this.profileDescription = profileDescription;
	}

	public String getLinkedinProfile() {
		return linkedinProfile;
	}

	public void setLinkedinProfile(String linkedinProfile) {
		this.linkedinProfile = linkedinProfile;
	}

	public String getResume() {
		return resume;
	}

	public void setResume(String resume) {
		this.resume = resume;
	}

	@Override
	public String toString() {
		return "RecruiterProfile [profileId=" + profileId + ", recruiterId=" + recruiterId + ", firstName=" + firstName
				+ ", lastName=" + lastName + ", phoneNumber=" + phoneNumber + ", companyName=" + companyName
				+ ", designation=" + designation + ", address=" + address + ", profileDescription=" + profileDescription
				+ ", linkedinProfile=" + linkedinProfile + ", resume=" + resume + "]";
	}
}