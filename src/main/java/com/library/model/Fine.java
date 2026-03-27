package com.library.model;
import java.util.Date;
public class Fine
{
    private int fineId;
    private int transactionId;
    private double amount;
    private boolean paidStatus;
    private Date paidDate;
    private Transaction transaction;

    public Fine() {}

    public Fine(int fineId, int transactionId, double amount, boolean paidStatus) {
        this.fineId = fineId;
        this.transactionId = transactionId;
        this.amount = amount;
        this.paidStatus = paidStatus;
    }

    // Getters and Setters
    public int getFineId() { return fineId; }
    public void setFineId(int fineId) { this.fineId = fineId; }

    public int getTransactionId() { return transactionId; }
    public void setTransactionId(int transactionId) { this.transactionId = transactionId; }

    public double getAmount() { return amount; }
    public void setAmount(double amount) { this.amount = amount; }

    public boolean isPaidStatus() { return paidStatus; }
    public void setPaidStatus(boolean paidStatus) { this.paidStatus = paidStatus; }

    public Date getPaidDate() { return paidDate; }
    public void setPaidDate(Date paidDate) { this.paidDate = paidDate; }

    public Transaction getTransaction() { return transaction; }
    public void setTransaction(Transaction transaction) { this.transaction = transaction; }
}