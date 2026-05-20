package utils;
import java.util.Random;

public class utils {
    private static final Random random = new Random();

    public static String generarPassword() {
        String text = "Test";
        long timestamp = System.currentTimeMillis();
        String specials = "!@#$%^&*()_+[]{}|;:,.<>?";
        Random random = new Random();
        char specialChar = specials.charAt(random.nextInt(specials.length()));
        return text + timestamp + specials;
    }

    public static String generarUsername() {
        int num = random.nextInt(100) + 1;
        int num2 = random.nextInt(10) + 1;
        return num2 + "qax" + num;
    }

    public static String generarTitulo() {
        long timestamp = System.currentTimeMillis();
        return "Post de prueba " + timestamp;
    }

    public static String generarBody() {
        return "Este es un body generado dinámicamente para pruebas con Karate.";
    }

    public static int generarUserId() {
        return random.nextInt(100) + 1;
    }

    public static void main(String[] args) {
    }
}