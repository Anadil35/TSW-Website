package model;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class PasswordUtil {
    public static String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashedBytes = md.digest(password.getBytes());

            StringBuilder sb = new StringBuilder();
            for (byte b : hashedBytes) {
                sb.append(String.format("%02x", b));
            }

            return sb.toString();

        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("Errore durante la cifratura SHA-256", e);
        }
    }

    // Verifica una password inserita confrontandola con l'hash salvato
    public static boolean checkPassword(String passwordInserita, String hashSalvato) {
        String hashInserito = hashPassword(passwordInserita);
        return hashInserito.equals(hashSalvato);
    }
}
