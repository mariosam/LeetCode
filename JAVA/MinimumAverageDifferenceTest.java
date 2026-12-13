/** 
 * @version JAVA
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ mvn clean test -Dtest=your.package.TestClassName
 */ 
package JAVA;

import static org.junit.Assert.assertEquals;
import org.junit.Test;

public class MinimumAverageDifferenceTest {

    @Test
	public void testMinimumAverageDifference() throws Exception {
        //Test 1
        int want = 3;
        int got =  MinimumAverageDifference.minimumAverageDifference( new int[]{2,5,3,9,5,3} );
        assertEquals(want, got);
        //Test 2
        want = 0;
        got =  MinimumAverageDifference.minimumAverageDifference( new int[]{0} );
        assertEquals(want, got);
	}

}
