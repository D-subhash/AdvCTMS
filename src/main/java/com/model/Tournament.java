package com.model;
public class Tournament  {
    private int id;
    private String tournamentName,venue,startDate,endDate,format,status;
    public int getId() {
        return id;
    }
    public void setId(int v) {
        id=v;
    }
    public String getTournamentName() {
        return tournamentName;
    }
    public void setTournamentName(String v) {
        tournamentName=v;
    }
    public String getVenue() {
        return venue;
    }
    public void setVenue(String v) {
        venue=v;
    }
    public String getStartDate() {
        return startDate;
    }
    public void setStartDate(String v) {
        startDate=v;
    }
    public String getEndDate() {
        return endDate;
    }
    public void setEndDate(String v) {
        endDate=v;
    }
    public String getFormat() {
        return format;
    }
    public void setFormat(String v) {
        format=v;
    }
    public String getStatus() {
        return status;
    }
    public void setStatus(String v) {
        status=v;
    }
}
