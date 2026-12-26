/**
 * @version JAVASCRIPT ECMAScript 6 
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ node NomeDaClasse.test
 */
import TEST from 'tape'
import { minDeletion } from './MinimumDeletionsForAtMostKDistinctCharacters.js'

TEST('Starting MinimumDeletionsForAtMostKDistinctCharacters test...', (t) => {
    //Test 1
    let want = 1
    let got = minDeletion("abc", 2)
    t.assert( want === got, "Expect: "+want)
    //Test 2
    want = 0
    got = minDeletion("aabb", 2)
    t.assert( want === got, "Expect: "+want)
    //Test 3
    want = 2
    got = minDeletion("yyyzz", 1)
    t.assert( want === got, "Expect: "+want)

    t.end()
})
