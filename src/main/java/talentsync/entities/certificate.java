package talentsync.entities;

public class certificate {

	private int id;
	private int profileId;
	private String certificate;
	private String duration;
	private String certificateLink;

	// Default constructor
	public certificate() {
	}

	// Parameterized constructor
	public certificate(int id, int profileId, String certificate, String duration, String certificateLink) {
		this.id = id;
		this.profileId = profileId;
		this.certificate = certificate;
		this.duration = duration;
		this.certificateLink = certificateLink;
	}

	// Getters and setters
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getProfileId() {
		return profileId;
	}

	public void setProfileId(int profileId) {
		this.profileId = profileId;
	}

	public String getCertificate() {
		return certificate;
	}

	public void setCertificate(String certificate) {
		this.certificate = certificate;
	}

	public String getDuration() {
		return duration;
	}

	public void setDuration(String duration) {
		this.duration = duration;
	}

	public String getCertificateLink() {
		return certificateLink;
	}

	public void setCertificateLink(String certificateLink) {
		this.certificateLink = certificateLink;
	}

	// toString method
	@Override
	public String toString() {
		return "Certificate{" + "id=" + id + ", profileId=" + profileId + ", certificate='" + certificate + '\''
				+ ", duration='" + duration + '\'' + ", certificateLink='" + certificateLink + '\'' + '}';
	}
}
