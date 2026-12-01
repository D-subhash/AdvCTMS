package com.dao;
import java.sql.*;
import java.util.*;
import com.model.*;
public class CTMSDAO  {
    public boolean login(String email,String password)  {
        String q="SELECT COUNT(*) FROM users WHERE email=? AND password=?";
        try(Connection c=ConnectionManager.getConnection();
        PreparedStatement p=c.prepareStatement(q)) {
            p.setString(1,email);
            p.setString(2,password);
            ResultSet r=p.executeQuery();
            return r.next()&&r.getInt(1)>0;
        }
        catch(Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public String getUserRole(String email, String password) {
        String sql = "SELECT role FROM users WHERE email = ? AND password = ?";

        try (Connection connection = ConnectionManager.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, email);
            statement.setString(2, password);

            try (ResultSet resultSet = statement.executeQuery()) {
                if (resultSet.next()) {
                    return resultSet.getString("role");
                }
            }
        } catch (SQLException exception) {
            exception.printStackTrace();
        }

        return null;
    }

    public boolean register(String name,String email,String password,String phone)  {
        String q="INSERT INTO users(name,email,password,phone,role) VALUES(?,?,?,?, 'USER')";
        try(Connection c=ConnectionManager.getConnection();
        PreparedStatement p=c.prepareStatement(q)) {
            p.setString(1,name);
            p.setString(2,email);
            p.setString(3,password);
            p.setString(4,phone);
            return p.executeUpdate()>0;
        }
        catch(Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public int count(String table) {
        try(Connection c=ConnectionManager.getConnection();
        Statement s=c.createStatement();
        ResultSet r=s.executeQuery("SELECT COUNT(*) FROM "+table)) {
            return r.next()?r.getInt(1):0;
        }
        catch(Exception e) {
            return 0;
        }
    }
    public List<Team> teams() {
        List<Team> a=new ArrayList<>();
        String q="SELECT * FROM teams ORDER BY id DESC";
        try(Connection c=ConnectionManager.getConnection();
        Statement s=c.createStatement();
        ResultSet r=s.executeQuery(q)) {
            while(r.next()) {
                Team t=new Team();
                t.setId(r.getInt("id"));
                t.setTeamName(r.getString("team_name"));
                t.setCity(r.getString("city"));
                t.setCoach(r.getString("coach"));
                t.setCaptain(r.getString("captain"));
                a.add(t);
            }
        }
        catch(Exception e) {
            e.printStackTrace();
        }
        return a;
    }
    public boolean saveTeam(Team t) {
        String q="INSERT INTO teams(team_name,city,coach,captain) VALUES(?,?,?,?)";
        try(Connection c=ConnectionManager.getConnection();
        PreparedStatement p=c.prepareStatement(q)) {
            p.setString(1,t.getTeamName());
            p.setString(2,t.getCity());
            p.setString(3,t.getCoach());
            p.setString(4,t.getCaptain());
            return p.executeUpdate()>0;
        }
        catch(Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public boolean deleteTeam(int id) {
        try(Connection c=ConnectionManager.getConnection();
        PreparedStatement p=c.prepareStatement("DELETE FROM teams WHERE id=?")) {
            p.setInt(1,id);
            return p.executeUpdate()>0;
        }
        catch(Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public List<Player> players() {
        List<Player>a=new ArrayList<>();
        String q="SELECT p.*,t.team_name FROM players p LEFT JOIN teams t ON p.team_id=t.id ORDER BY p.id DESC";
        try(Connection c=ConnectionManager.getConnection();
        Statement s=c.createStatement();
        ResultSet r=s.executeQuery(q)) {
            while(r.next()) {
                Player p=new Player();
                p.setId(r.getInt("id"));
                p.setName(r.getString("name"));
                p.setAge(r.getInt("age"));
                p.setRole(r.getString("role"));
                p.setBattingStyle(r.getString("batting_style"));
                p.setBowlingStyle(r.getString("bowling_style"));
                p.setTeamId(r.getInt("team_id"));
                p.setEmail(r.getString("email"));
                p.setPhone(r.getString("phone"));
                p.setTeamName(r.getString("team_name"));
                a.add(p);
            }
        }
        catch(Exception e) {
            e.printStackTrace();
        }
        return a;
    }
    public boolean savePlayer(Player p) {
        String q="INSERT INTO players(name,age,role,batting_style,bowling_style,team_id,email,phone) VALUES(?,?,?,?,?,?,?,?)";
        try(Connection c=ConnectionManager.getConnection();
        PreparedStatement s=c.prepareStatement(q)) {
            s.setString(1,p.getName());
            s.setInt(2,p.getAge());
            s.setString(3,p.getRole());
            s.setString(4,p.getBattingStyle());
            s.setString(5,p.getBowlingStyle());
            if(p.getTeamId()==0)s.setNull(6,Types.INTEGER);
            else s.setInt(6,p.getTeamId());
            s.setString(7,p.getEmail());
            s.setString(8,p.getPhone());
            return s.executeUpdate()>0;
        }
        catch(Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public boolean deletePlayer(int id) {
        try(Connection c=ConnectionManager.getConnection();
        PreparedStatement p=c.prepareStatement("DELETE FROM players WHERE id=?")) {
            p.setInt(1,id);
            return p.executeUpdate()>0;
        }
        catch(Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public List<Tournament> tournaments() {
        List<Tournament>a=new ArrayList<>();
        try(Connection c=ConnectionManager.getConnection();
        Statement s=c.createStatement();
        ResultSet r=s.executeQuery("SELECT * FROM tournaments ORDER BY id DESC")) {
            while(r.next()) {
                Tournament t=new Tournament();
                t.setId(r.getInt("id"));
                t.setTournamentName(r.getString("tournament_name"));
                t.setVenue(r.getString("venue"));
                t.setStartDate(r.getString("start_date"));
                t.setEndDate(r.getString("end_date"));
                t.setFormat(r.getString("format"));
                t.setStatus(r.getString("status"));
                a.add(t);
            }
        }
        catch(Exception e) {
            e.printStackTrace();
        }
        return a;
    }
    public boolean saveTournament(Tournament t) {
        String q="INSERT INTO tournaments(tournament_name,venue,start_date,end_date,format,status) VALUES(?,?,?,?,?,?)";
        try(Connection c=ConnectionManager.getConnection();
        PreparedStatement p=c.prepareStatement(q)) {
            p.setString(1,t.getTournamentName());
            p.setString(2,t.getVenue());
            p.setString(3,t.getStartDate());
            p.setString(4,t.getEndDate());
            p.setString(5,t.getFormat());
            p.setString(6,t.getStatus());
            return p.executeUpdate()>0;
        }
        catch(Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public boolean deleteTournament(int id) {
        try(Connection c=ConnectionManager.getConnection();
        PreparedStatement p=c.prepareStatement("DELETE FROM tournaments WHERE id=?")) {
            p.setInt(1,id);
            return p.executeUpdate()>0;
        }
        catch(Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public List<Match> matches() {
        List<Match>a=new ArrayList<>();
        String q="SELECT m.*,t.tournament_name,a.team_name AS one_name,b.team_name AS two_name FROM matches m LEFT JOIN tournaments t ON m.tournament_id=t.id LEFT JOIN teams a ON m.team_one=a.id LEFT JOIN teams b ON m.team_two=b.id ORDER BY m.match_date DESC";
        try(Connection c=ConnectionManager.getConnection();
        Statement s=c.createStatement();
        ResultSet r=s.executeQuery(q)) {
            while(r.next()) {
                Match m=new Match();
                m.setId(r.getInt("id"));
                m.setTournamentName(r.getString("tournament_name"));
                m.setTeamOneName(r.getString("one_name"));
                m.setTeamTwoName(r.getString("two_name"));
                m.setMatchDate(r.getString("match_date"));
                m.setVenue(r.getString("venue"));
                m.setResult(r.getString("result"));
                m.setStatus(r.getString("status"));
                a.add(m);
            }
        }
        catch(Exception e) {
            e.printStackTrace();
        }
        return a;
    }
    public boolean saveMatch(Match m) {
        if (m.getTeamOne() == m.getTeamTwo()) {
            return false;
        }
        String q="INSERT INTO matches(tournament_id,team_one,team_two,match_date,venue,result,status) VALUES(?,?,?,?,?,?,?)";
        try(Connection c=ConnectionManager.getConnection();
        PreparedStatement p=c.prepareStatement(q)) {
            p.setInt(1,m.getTournamentId());
            p.setInt(2,m.getTeamOne());
            p.setInt(3,m.getTeamTwo());
            p.setString(4,m.getMatchDate());
            p.setString(5,m.getVenue());
            p.setString(6,m.getResult());
            p.setString(7,m.getStatus());
            return p.executeUpdate()>0;
        }
        catch(Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public boolean deleteMatch(int id) {
        try(Connection c=ConnectionManager.getConnection();
        PreparedStatement p=c.prepareStatement("DELETE FROM matches WHERE id=?")) {
            p.setInt(1,id);
            return p.executeUpdate()>0;
        }
        catch(Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
