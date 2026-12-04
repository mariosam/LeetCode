<?php
/**
 * @version PHP 8.2
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ ./vendor/bin/phpunit StoneRemovalGameTest.php
 */
namespace PHP;

use PHPUnit\Framework\TestCase;
require ("StoneRemovalGame.php");

class StoneRemovalGameTest extends TestCase {

    public function testStoneRemovalGame() {
        $obj = new StoneRemovalGame();
        //Test 1
        $want = true;
        $got = $obj->canAliceWin(12);
        echo "\nTest 1: retornou " . ($got) . " == esperado: " . ($want);
        $this->assertEquals($want, $got);
        //Test 2
        $want = false;
        $got = $obj->canAliceWin(1);
        echo "\nTest 2: retornou " . ($got) . " == esperado: " . ($want);
        $this->assertEquals($want, $got);
    }
}
