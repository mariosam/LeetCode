/**
 * @version JAVASCRIPT ECMAScript 6 
 * @author MARIO SAM <eu@mariosam.com.br>
 * @see I would love to work with you instead solving web code tests: hire me!
 * $ node NomeDaClasse.test
 */
import TEST from 'tape'
import { minimumAverageDifference } from './MinimumAverageDifference.js'

TEST('Starting MinimumAverageDifference test...', (t) => {
    //Test 1
    let want = 3
    let got = minimumAverageDifference( [2,5,3,9,5,3] )
    t.assert( want === got, "Expect: "+want)
    //Test 2
    want = 0
    got = minimumAverageDifference( [0] )
    t.assert( want === got, "Expect: "+want)

    t.end()
})
