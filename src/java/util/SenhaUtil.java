package util;

import org.mindrot.jbcrypt.BCrypt;

public class SenhaUtil {

    // ====================================================
    // Método para gerar o hash da senha
    // ====================================================
    public static String hash(String senha) {
        // Gera um salt e retorna o hash
        return BCrypt.hashpw(senha, BCrypt.gensalt(12));
    }

    // ====================================================
    // Método para verificar se a senha digitada bate com o hash armazenado
    // ====================================================
    public static boolean verificar(String senhaDigitada, String senhaHash) {
        if (senhaHash == null || !senhaHash.startsWith("$2a$")) {
            throw new IllegalArgumentException("Hash de senha inválido.");
        }
        return BCrypt.checkpw(senhaDigitada, senhaHash);
    }
}
