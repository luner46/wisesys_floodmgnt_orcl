package kr.go.hrfco.common.util;

import org.springframework.security.crypto.encrypt.Encryptors;
import org.springframework.security.crypto.encrypt.TextEncryptor;

public class EnCryptor {
    private static final String PASSWORD = "TEST_KEY";
    private static final String SALT = "12345678";

    private static final TextEncryptor encryptor = Encryptors.text(PASSWORD, SALT);

    public static String encrypt(String plainText) {
        return encryptor.encrypt(plainText);
    }

    public static String decrypt(String cipherText) {
        return encryptor.decrypt(cipherText);
    }
    
    public static void main(String[] args) {
        String encryptedDriverClassName = encryptor.encrypt("oracle.jdbc.OracleDriver");
        String encryptedURL = encryptor.encrypt("jdbc:oracle:thin:@//192.168.0.81:1521/orcl.oracle.com");
        String encryptedID = encryptor.encrypt("plt");
        String encryptedPWD = encryptor.encrypt("plt1");
        
        // System.out.println("DB : " + encryptedDriverClassName+ " | Encrypted URL : " + encryptedURL + " | Encrypted ID : " + encryptedID + " | Encrypted PWD : " + encryptedPWD );
	}
}



