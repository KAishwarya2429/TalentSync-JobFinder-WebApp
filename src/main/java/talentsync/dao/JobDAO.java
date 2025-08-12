package talentsync.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import talentsync.entities.JobPosted;

public class JobDAO {
    private Connection con;

    public JobDAO(Connection con) {
        this.con = con;
    }

    public int getTotalJobs() {
        int count = 0;
        String query = "SELECT COUNT(*) FROM job_posted";
        try (PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                count = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return count;
    }

    public List<JobPosted> getAllJobs() {
        List<JobPosted> list = new ArrayList<>();
        String query = "SELECT * FROM job_posted ORDER BY created_at DESC";
        try (PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                JobPosted job = new JobPosted(
                    rs.getInt("job_id"),
                    rs.getInt("recruiter_id"),
                    rs.getString("job_title"),
                    rs.getString("company_title"),
                    rs.getString("location"),
                    rs.getString("job_type"),
                    rs.getString("salary"),
                    rs.getString("required_experience"),
                    rs.getString("job_description"),
                    rs.getTimestamp("created_at")
                );
                list.add(job);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
