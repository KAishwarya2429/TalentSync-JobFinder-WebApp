package talentsync.entities;

import java.sql.Timestamp;

public class RecruiterPost {

	private int id;
    private int recruiterId;
    private String content;
    private String imagePath;
    private Timestamp createdAt;
	public RecruiterPost() {
		super();
		// TODO Auto-generated constructor stub
	}
	public RecruiterPost(int id, int recruiterId, String content, String imagePath, Timestamp createdAt) {
		super();
		this.id = id;
		this.recruiterId = recruiterId;
		this.content = content;
		this.imagePath = imagePath;
		this.createdAt = createdAt;
	}
	public RecruiterPost(int recruiterId, String content, String imagePath, Timestamp createdAt) {
		super();
		this.recruiterId = recruiterId;
		this.content = content;
		this.imagePath = imagePath;
		this.createdAt = createdAt;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public int getRecruiterId() {
		return recruiterId;
	}
	public void setRecruiterId(int recruiterId) {
		this.recruiterId = recruiterId;
	}
	public String getContent() {
		return content;
	}
	public void setContent(String content) {
		this.content = content;
	}
	public String getImagePath() {
		return imagePath;
	}
	public void setImagePath(String imagePath) {
		this.imagePath = imagePath;
	}
	public Timestamp getCreatedAt() {
		return createdAt;
	}
	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}
	@Override
	public String toString() {
		return "RecruiterPost [id=" + id + ", recruiterId=" + recruiterId + ", content=" + content + ", imagePath="
				+ imagePath + ", createdAt=" + createdAt + "]";
	}   
}