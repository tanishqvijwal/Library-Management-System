package com.library.model;
public class Membership
{
    private int membershipId;
    private String type;
    private int maxBooks;
    private int durationDays;
    private double finePerDay;

    public Membership() {}

    public Membership(int membershipId, String type, int maxBooks, int durationDays, double finePerDay) {
        this.membershipId = membershipId;
        this.type = type;
        this.maxBooks = maxBooks;
        this.durationDays = durationDays;
        this.finePerDay = finePerDay;
    }

    // Getters and Setters
    public int getMembershipId() { return membershipId; }
    public void setMembershipId(int membershipId) { this.membershipId = membershipId; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public int getMaxBooks() { return maxBooks; }
    public void setMaxBooks(int maxBooks) { this.maxBooks = maxBooks; }

    public int getDurationDays() { return durationDays; }
    public void setDurationDays(int durationDays) { this.durationDays = durationDays; }

    public double getFinePerDay() { return finePerDay; }
    public void setFinePerDay(double finePerDay) { this.finePerDay = finePerDay; }
}