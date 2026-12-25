<?php
/**
 * @version PHP 8.2.0
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */
namespace PHP;

class MinimumDeletionsForAtMostKDistinctCharacters {    

    /**
     * @param String $s
     * @param Integer $k
     * @return Integer
     */
    function minDeletion($s, $k) {
        $cnt = array_fill(0, 26, 0);
        for ($i = 0; $i < strlen($s); $i++) {
            $cnt[ord($s[$i]) - ord('a')]++;
        }

        sort($cnt);
        $ans = 0;
        for ($i = 0; $i + $k < 26; $i++) {
            $ans += $cnt[$i];
        }
        return $ans;
    }
}
