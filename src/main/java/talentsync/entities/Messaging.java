package talentsync.entities;

import java.sql.Timestamp;

public class Messaging {
	private int messageId;
	private int senderId;
	private int receiverId;
	private String message;
	private Timestamp sentAt;

	public Messaging() {

	}

	public Messaging(int senderId, int receiverId, String message) {
		this.senderId = senderId;
		this.receiverId = receiverId;
		this.message = message;
	}

	public Messaging(int messageId, int senderId, int receiverId, String message, Timestamp sentAt) {
		this.messageId = messageId;
		this.senderId = senderId;
		this.receiverId = receiverId;
		this.message = message;
		this.sentAt = sentAt;
	}

	public int getMessageId() {
		return messageId;
	}

	public void setMessageId(int messageId) {
		this.messageId = messageId;
	}

	public int getSenderId() {
		return senderId;
	}

	public void setSenderId(int senderId) {
		this.senderId = senderId;
	}

	public int getReceiverId() {
		return receiverId;
	}

	public void setReceiverId(int receiverId) {
		this.receiverId = receiverId;
	}

	public String getMessage() {
		return message;
	}

	public void setMessage(String message) {
		this.message = message;
	}

	public Timestamp getSentAt() {
		return sentAt;
	}

	public void setSentAt(Timestamp sentAt) {
		this.sentAt = sentAt;
	}

	@Override
	public String toString() {
		return "Messaging{" + "messageId=" + messageId + ", senderId=" + senderId + ", receiverId=" + receiverId
				+ ", message='" + message + '\'' + ", sentAt=" + sentAt + '}';
	}
}
