<?php
/**
 * @version PHP 8.2
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 */
namespace PHP;

class StoneRemovalGame {    

    /**
     * @param Integer $n
     * @return Boolean
     */
    function canAliceWin($n) {
        for ($stones = 10; $stones >= 0; --$stones) {
            if ($stones > $n) {
                return $stones % 2 === 1;
            }
            $n -= $stones;
        }
        throw new Exception();
    }

}
