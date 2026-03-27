package com.library.utils;
import com.library.model.Membership;
import java.util.Date;
import java.util.concurrent.TimeUnit;
public class FineCalculator
{
    public static double calculateFine(Date dueDate, Date returnDate, Membership membership)
    {
        if (returnDate == null)
        {
            returnDate = new Date();
        }
        if (returnDate.before(dueDate) || returnDate.equals(dueDate))
        {
            return 0;
        }
        long diffInMillies = Math.abs(returnDate.getTime() - dueDate.getTime());
        long daysOverdue = TimeUnit.DAYS.convert(diffInMillies, TimeUnit.MILLISECONDS);
        return daysOverdue * membership.getFinePerDay();
    }
    public static int getDaysOverdue(Date dueDate)
    {
        Date today = new Date();
        if (today.before(dueDate))
        {
            return 0;
        }
        long diffInMillies = Math.abs(today.getTime() - dueDate.getTime());
        return (int) TimeUnit.DAYS.convert(diffInMillies, TimeUnit.MILLISECONDS);
    }
}