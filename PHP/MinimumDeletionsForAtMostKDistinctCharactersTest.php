<?php
/**
 * @version PHP 8.2.0
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ ./vendor/bin/phpunit MinimumDeletionsForAtMostKDistinctCharactersTest.php
 */
namespace PHP;

use PHPUnit\Framework\TestCase;
require ("MinimumDeletionsForAtMostKDistinctCharacters.php");

class MinimumDeletionsForAtMostKDistinctCharactersTest extends TestCase {

    public function testMinimumDeletionsForAtMostKDistinctCharacters() {
        $obj = new MinimumDeletionsForAtMostKDistinctCharacters();
        //Test 1
        $want = 1;
        $got = $obj->minDeletion( "abc", 2 );
        echo "\nTest 1: retornou " . $got . " == esperado: " . $want;
        $this->assertEquals($want, $got);
        //Test 2
        $want = 0;
        $got = $obj->minDeletion( "aabb", 2 );
        echo "\nTest 2: retornou " . $got . " == esperado: " . $want;
        $this->assertEquals($want, $got);
        //Test 3
        $want = 2;
        $got = $obj->minDeletion( "yyyzz", 1 );
        echo "\nTest 2: retornou " . $got . " == esperado: " . $want;
        $this->assertEquals($want, $got);
    }
}
