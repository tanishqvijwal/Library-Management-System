package com.library.utils;
import java.util.regex.Pattern;
public class ValidationUtils
{
    private static final String EMAIL_REGEX = "^[A-Za-z0-9+_.-]+@(.+)$";
    private static final String PHONE_REGEX = "^[0-9]{10}$";
    private static final String ISBN_REGEX = "^(97(8|9))?[0-9]{9}[0-9X]$";
    public static boolean isValidEmail(String email)
    {
        return email != null && Pattern.matches(EMAIL_REGEX, email);
    }
    public static boolean isValidPhone(String phone)
    {
        return phone != null && Pattern.matches(PHONE_REGEX, phone);
    }
    public static boolean isValidISBN(String isbn)
    {
        return isbn == null || Pattern.matches(ISBN_REGEX, isbn);
    }
    public static boolean isValidUsername(String username)
    {
        return username != null && username.length() >= 3 && username.length() <= 20;
    }
    public static boolean isValidPassword(String password)
    {
        return password != null && password.length() >= 6;
    }
}