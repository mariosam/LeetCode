/** 
 * @version JAVA
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ mvn clean test -Dtest=your.package.TestClassName
 */ 
package JAVA;

import static org.junit.Assert.assertEquals;

import org.junit.Test;

public class StoneRemovalGameTest {

    @Test
	public void testStoneRemovalGame() throws Exception {
        //Test 1
        boolean want = true;
        boolean got = StoneRemovalGame.canAliceWin(12);
        assertEquals(want, got);
        //Test 2
        want = false;
        got = StoneRemovalGame.canAliceWin(1);
        assertEquals(want, got);
	}

}
