package com.mental.util;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordUtil {

    /**
     * 使用BCrypt加密密码
     * @param rawPassword 原始密码
     * @return 加密后的密码
     */
    public static String encryptPassword(String rawPassword) {
        return BCrypt.hashpw(rawPassword, BCrypt.gensalt());
    }

    /**
     * 验证密码是否正确
     * @param rawPassword 原始密码
     * @param hashedPassword 加密后的密码
     * @return 密码正确返回true
     */
    public static boolean verifyPassword(String rawPassword, String hashedPassword) {
        return BCrypt.checkpw(rawPassword, hashedPassword);
    }

    /**
     * 生成管理员初始密码的加密值
     * @param args 命令行参数
     */
    public static void main(String[] args) {
        String adminPassword = "admin123";
        String encrypted = encryptPassword(adminPassword);
        System.out.println("管理员密码加密结果: " + encrypted);
    }
}