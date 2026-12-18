<?php
/**
 * @version PHP 8.2.22
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ ./vendor/bin/phpunit LongestNonDecreasingSubarrayAfterReplacingAtMostOneElementTest.php
 */
namespace PHP;

use PHPUnit\Framework\TestCase;
require ("LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement.php");

class LongestNonDecreasingSubarrayAfterReplacingAtMostOneElementTest extends TestCase {

    public function testLongestNonDecreasingSubarrayAfterReplacingAtMostOneElement() {
        $obj = new LongestNonDecreasingSubarrayAfterReplacingAtMostOneElement();
        //Test 1
        $want = 4;
        $got = $obj->longestSubarray( [1,2,3,1,2] );
        echo "\nTest 1: retornou " . $got . " == esperado: " . $want;
        $this->assertEquals($want, $got);
        //Test 2
        $want = 5;
        $got = $obj->longestSubarray( [2,2,2,2,2] );
        echo "\nTest 2: retornou " . $got . " == esperado: " . $want;
        $this->assertEquals($want, $got);
    }
}
