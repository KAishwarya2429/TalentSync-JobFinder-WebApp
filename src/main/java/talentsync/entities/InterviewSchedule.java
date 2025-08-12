package talentsync.entities;

import java.time.LocalDate;
import java.time.LocalTime;

public class InterviewSchedule {
    private int candidateId;
    private int interviewId;
    private String candidateName;
    private String appliedFor;
    private LocalDate date;
    private LocalTime time;
    private String status;

    public InterviewSchedule() {}

    public InterviewSchedule(int candidateId, int interviewId, String candidateName, String appliedFor, LocalDate date, LocalTime time, String status) {
        this.candidateId = candidateId;
        this.interviewId = interviewId;
        this.candidateName = candidateName;
        this.appliedFor = appliedFor;
        this.date = date;
        this.time = time;
        this.status = status;
    }

    // Getters and Setters

    public int getCandidateId() {
        return candidateId;
    }

    public void setCandidateId(int candidateId) {
        this.candidateId = candidateId;
    }

    public int getInterviewId() {
        return interviewId;
    }

    public void setInterviewId(int interviewId) {
        this.interviewId = interviewId;
    }

    public String getCandidateName() {
        return candidateName;
    }

    public void setCandidateName(String candidateName) {
        this.candidateName = candidateName;
    }

    public String getAppliedFor() {
        return appliedFor;
    }

    public void setAppliedFor(String appliedFor) {
        this.appliedFor = appliedFor;
    }

    public LocalDate getDate() {
        return date;
    }

    public void setDate(LocalDate date) {
        this.date = date;
    }

    public LocalTime getTime() {
        return time;
    }

    public void setTime(LocalTime time) {
        this.time = time;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
