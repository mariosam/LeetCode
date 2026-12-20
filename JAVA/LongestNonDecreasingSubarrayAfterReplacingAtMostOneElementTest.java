/** 
 * @version JAVA
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ mvn clean test -Dtest=your.package.TestClassName
 */ 
package JAVA;

import static org.junit.Assert.assertEquals;
import org.junit.Test;

public class LongestNonDecreasingSubarrayAfterReplacingAtMostOneElementTest {

    @Test
	public void testLongestNonDecreasingSubarrayAfterReplacingAtMostOneElement() throws Exception {
        //Test 1
        int want = 4;
        int got = LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement.longestSubarray( new int[]{1,2,3,1,2} );
        assertEquals(want, got);
        //Test 2
        want = 5;
        got = LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement.longestSubarray( new int[]{2,2,2,2,2} );
        assertEquals(want, got);
	}

}
