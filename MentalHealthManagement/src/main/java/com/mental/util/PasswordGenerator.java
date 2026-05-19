package com.mental.util;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordGenerator {
    public static void main(String[] args) {
        String password = "admin123";
        String hashed = BCrypt.hashpw(password, BCrypt.gensalt(10));
        System.out.println("密码: " + password);
        System.out.println("BCrypt哈希: " + hashed);
        System.out.println("验证: " + BCrypt.checkpw(password, hashed));
    }
}