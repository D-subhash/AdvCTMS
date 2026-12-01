package com.model;
public class Match  {
    private int id,tournamentId,teamOne,teamTwo;
    private String tournamentName,teamOneName,teamTwoName,matchDate,venue,result,status;
    public int getId() {
        return id;
    }
    public void setId(int v) {
        id=v;
    }
    public int getTournamentId() {
        return tournamentId;
    }
    public void setTournamentId(int v) {
        tournamentId=v;
    }
    public int getTeamOne() {
        return teamOne;
    }
    public void setTeamOne(int v) {
        teamOne=v;
    }
    public int getTeamTwo() {
        return teamTwo;
    }
    public void setTeamTwo(int v) {
        teamTwo=v;
    }
    public String getTournamentName() {
        return tournamentName;
    }
    public void setTournamentName(String v) {
        tournamentName=v;
    }
    public String getTeamOneName() {
        return teamOneName;
    }
    public void setTeamOneName(String v) {
        teamOneName=v;
    }
    public String getTeamTwoName() {
        return teamTwoName;
    }
    public void setTeamTwoName(String v) {
        teamTwoName=v;
    }
    public String getMatchDate() {
        return matchDate;
    }
    public void setMatchDate(String v) {
        matchDate=v;
    }
    public String getVenue() {
        return venue;
    }
    public void setVenue(String v) {
        venue=v;
    }
    public String getResult() {
        return result;
    }
    public void setResult(String v) {
        result=v;
    }
    public String getStatus() {
        return status;
    }
    public void setStatus(String v) {
        status=v;
    }
}
