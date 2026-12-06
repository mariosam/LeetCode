/**
 * @version JAVA
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */
package JAVA;

public class StoneRemovalGame {

    public static void main(String[] args) {
        System.out.printf("Resultado: %d\n", canAliceWin(5));
    }

    public static boolean canAliceWin(int n) {
        for (int stones = 10; stones >= 0; --stones) {
            if (stones > n)
                return stones % 2 == 1;
            n -= stones;
        }
        throw new IllegalArgumentException();
    }

}
