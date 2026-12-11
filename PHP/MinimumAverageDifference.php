<?php
/**
 * @version PHP 8.2.0
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */
namespace PHP;

class MinimumAverageDifference {    

    /**
     * @param Integer[] $nums
     * @return Integer
     */
    function minimumAverageDifference($nums) {
        $n = count($nums);
        $prefixSum = array_fill(0, $n + 1, 0);
        $suffixSum = array_fill(0, $n + 1, 0);
        $ans = -1;
        $minDiff = PHP_INT_MAX;

        for ($i = 0; $i < $n; $i++) {
            $prefixSum[$i + 1] = $prefixSum[$i] + $nums[$i];
        }

        for ($i = $n - 1; $i >= 0; $i--) {
            $suffixSum[$i] = $suffixSum[$i + 1] + $nums[$i];
        }

        for ($i = 0; $i < $n; $i++) {
            $leftAverage = intdiv($prefixSum[$i + 1], $i + 1);
            $rightAverage = $suffixSum[$i + 1];

            if ($i != $n - 1) {
                $rightAverage = intdiv($rightAverage, $n - 1 - $i);
            }
            $currDifference = abs($leftAverage - $rightAverage);

            if ($currDifference < $minDiff) {
                $minDiff = $currDifference;
                $ans = $i;
            }
        }
        return $ans;
    }
}
