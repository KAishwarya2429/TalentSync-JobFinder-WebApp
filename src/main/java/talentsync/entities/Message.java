package talentsync.entities;

import java.time.LocalDateTime;

public class Message {
    private int msgid;
    private String name;
    private String email;
    private String subject;
    private String message;
    private LocalDateTime createdAt;

    // Getters and Setters
    public int getMsgid() { return msgid; }
    public void setMsgid(int msgid) { this.msgid = msgid; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getSubject() { return subject; }
    public void setSubject(String subject) { this.subject = subject; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
}
